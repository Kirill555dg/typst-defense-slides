#!/usr/bin/env python3
"""Проверка всех демонстраций и ожидаемых ошибок. Только стандартная библиотека."""
from pathlib import Path
import argparse
import json
import re
import shutil
import subprocess as sp
from tempfile import TemporaryDirectory
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[1]
DECK = '''#import "../lib.typ": *
#let (setup, cover, slide, columns, chain, bars, ..) = deck()
#show: setup
'''


def compile_pdf(work, name, expected=None, emblem=False):
    out = work / (name + ".pdf")
    options = ["--input", "emblem=" + emblem] if emblem else []
    result = sp.run(["typst", "compile", "--creation-timestamp", "1767225600", "--root", str(work),
                     *options, str(work / "examples" / (name + ".typ")), str(out)],
                    text=True, capture_output=True)
    if expected is not None:
        assert result.returncode and expected in result.stderr, (name, expected, result.stderr)
    else:
        assert not result.returncode and not result.stderr.strip(), (name, result.stderr)
        return out


def verify_header(file, emblem, wrapped=False):
    """Сверяем отпечаток, включая знак и выносные элементы букв, при 144 dpi."""
    pgm = sp.check_output(["pdftoppm", "-gray", "-r", "144", "-singlefile", "-H", "280", str(file)])
    fmt, size, maximum, pixels = pgm.split(b"\n", 3)
    assert (fmt, size, maximum) == (b"P5", b"1920 280", b"255")

    def extent(left, right):
        # Учитываем реальную краску знака, исключаем прозрачные поля PNG.
        points = [(x / 2, y / 2) for y in range(280) for x in range(left * 2, right * 2)
                  if pixels[y * 1920 + x] < 200]
        assert points, (file.name, left, right)
        x, y = zip(*points)
        return min(x), max(x), min(y), max(y)

    x, _, top, bottom = extent(113 if emblem else 0, 960)
    center = (top + bottom) / 2
    assert abs(center - 70) <= 1.5, (file.name, center)
    assert (bottom - top > 75) == wrapped, (file.name, top, bottom)
    if emblem:
        left, right, y, y1 = extent(0, 113)
        assert abs(center - (y + y1) / 2) <= 1.5, (file.name, center, y, y1)
        assert min(x - right, y, left, 140.5 - y1) >= (right - left) * 2 / 5
    else:
        left = x
    # Официальные JPG содержат узкую белую кайму.
    assert 44 <= left <= 48, (file.name, left)


def wrapping(work):
    # Нейтральная фигура вместо символики университета в общедоступном тесте.
    course = (work / "examples" / "coursework.typ").read_text()
    course = course.replace("emblem: mark",
        "emblem: rect(width: 61pt, height: 69pt, fill: black), "
        "department: [Кафедра инструментального и прикладного программного обеспечения "
        "и методов исследования информационных систем]")
    (work / "examples" / "wrapped.typ").write_text(course)
    verify_header(compile_pdf(work, "wrapped"), True, wrapped=True)


def verify(file, variant, emblem=False):
    data = sp.check_output(["pdftotext", "-bbox", str(file), "-"])
    root = ET.fromstring(data)
    slides = root.findall(".//{*}page")
    assert len(slides) == (15 if variant == "iippo" else 8)
    for i, page in enumerate(slides, 1):
        assert float(page.get("width")) == 960 and float(page.get("height")) == 540
        words = page.findall(".//{*}word")
        assert words
        for word in words:
            x, y, x1, y1 = [float(word.get(k)) for k in ("xMin", "yMin", "xMax", "yMax")]
            assert 0 <= x < x1 <= 960 and 0 <= y < y1 <= 540, (i, word.text, x, y, x1, y1)
            if variant == "branded":
                if i == 1:
                    assert 188 <= x and x1 <= 725 and 112 <= y <= 393, (i, word.text)
                elif y < 100:
                    assert x1 <= 844, (i, word.text, "логотип")
    text = sp.check_output(["pdftotext", "-layout", str(file), "-"], text=True).split("\f")
    assert ("Институт информационных технологий" in text[0]) == (variant in ("mirea", "iippo", "coursework"))
    if variant in ("coursework", "iippo"):
        verify_header(file, emblem)
        inventory = sp.check_output(["pdfimages", "-list", str(file)], text=True)
        images = re.findall(r"^\s*(\d+)\s+\d+\s+image\s", inventory, re.M)
        assert images == (["1"] if emblem else []), (variant, images)
    if variant == "coursework":
        cover = " ".join(text[0].split())
        for field in ("Российский технологический университет", "Институт информационных технологий",
                      "Кафедра инструментального и прикладного программного обеспечения",
                      "Курсовая работа по дисциплине «Методы анализа данных»",
                      "Оценка общей доли успешных запросов в сериях разного объёма",
                      "ХХ-00-00", "Иванов Иван Иванович", "Петров Пётр Петрович", "Москва 2026"):
            assert field in cover, field
        assert "Доклад окончен." not in text[7] and "2.А." not in text[1]
    if variant == "iippo":
        records = ("Российский технологический университет", "Институт информационных технологий",
                   "Кафедра инструментального и прикладного программного обеспечения",
                   "09.03.04 Программная инженерия",
                   "Разработка программных продуктов и проектирование информационных систем",
                   "Оценка общей доли успешных запросов в сериях разного объёма",
                   "ХХ-00-00", "Иванов Иван Иванович", "Петров Пётр Петрович",
                   "кандидат технических наук", "доцент", "Москва 2026")
        assert all(field in " ".join(text[0].split()) for field in records), text[0]
        expected = "1. 2.А. 2.Б. 3. 4. 5. 6.А. 6.Б. 7. 8. 9. 10. 11. 12. 13.".split()
        for p, label in enumerate(expected):
            assert re.search(r"^" + re.escape(label) + r" [А-ЯЁ]", text[p], re.M), (p, label)
        assert "Спасибо за внимание. Доклад окончен." in text[14]
        # Между общими сюжетами вставлены цели, формулы, сравнение весов и вывод.
        text = [text[i] for i in (0, 3, 4, 5, 7, 9, 10, 13)]
    assert "98 %" in text[1] and "88 %" in text[1] and "93 %" in text[1]
    table = " ".join(text[3].split())
    assert "Первая 800 784 16 98 %" in table and "Вторая 200 176 24 88 %" in table
    assert "1000" in text[3] and "960" in text[3] and "96%" in text[4].replace(" ", "")
    for line in ("if total <= 0 or not 0 <= ok <= total:", "raise ValueError", "round(rate(960, 1000))"):
        assert line in text[5], (variant, line)
    assert "16 шт." in text[6] and "24 шт." in text[6] and "96 %" in text[6]
    assert "96 %" in text[7] and "3 п. п." in text[7] and "Граница вывода" in text[7]


def failures(work):
    cases = [
        ('#cover[#lorem(200)][Автор]', 'заголовок обложки'),
        ('#slide[#lorem(130)][Текст]', 'Переполнение области'),
        ('#slide[Вопрос][#lorem(800)]', 'основной текст'),
        ('#slide([Вопрос], source: lorem(180))[Текст]', 'источник'),
        ('#slide[Пример][#columns(ratio: 100%)[А][Б]]', 'Доля первой колонки'),
        ('#slide[Пример][#chain[А]]', 'от двух до четырёх'),
        ('#slide[Пример][#bars(([Тест], 101))]', 'вне шкалы'),
        ('#slide[Пример][#bars(([Тест], -1))]', 'вне шкалы'),
        ('#slide[Пример][#bars(([Тест], 0), limit: 0)]', 'положительный максимум'),
    ]
    for body, diagnostic in cases:
        (work / "examples" / "invalid.typ").write_text(DECK + body)
        compile_pdf(work, "invalid", diagnostic)
    department = (work / "examples" / "iippo.typ").read_text()
    department_cases = [
        ('group: [ХХ-00-00]', 'group: none', 'реквизиты титульного слайда'),
        ('[Постановка задачи]', '[постановка задачи]', 'прописной буквы'),
        ('[Постановка задачи]', '[Постановка задачи.]', 'точку в конце'),
        ('emblem: mark', 'emblem: mark, theme: (title-size: 15pt)', 'крупнее основного текста'),
    ]
    for before, after, diagnostic in department_cases:
        (work / "examples" / "invalid.typ").write_text(department.replace(before, after))
        compile_pdf(work, "invalid", diagnostic)
    course = (work / "examples" / "coursework.typ").read_text()
    course_cases = [
        ('default: "no"', 'default: "unknown"', 'Допустимые варианты emblem'),
        ('emblem: mark', 'emblem: rect(width: 95pt, height: 100pt)', 'охранного поля'),
        ('emblem: mark', 'department: lorem(150)', 'вуз и подразделения'),
        ('subject: [Методы анализа данных]', 'subject: none', 'реквизиты курсовой работы'),
        ('group: [ХХ-00-00]', 'group: []', 'реквизиты курсовой работы'),
        ('subject: [Методы анализа данных]', 'subject: lorem(150)', 'дисциплина'),
    ]
    for before, after, diagnostic in course_cases:
        (work / "examples" / "invalid.typ").write_text(course.replace(before, after))
        compile_pdf(work, "invalid", diagnostic)
    path = work / "examples" / "series.json"
    changed = json.loads(path.read_text())
    changed[0]["ok"] -= 1
    path.write_text(json.dumps(changed, ensure_ascii=False))
    compile_pdf(work, "neutral", "Изменились данные серий")
    print(f"Ожидаемые ошибки — {len(cases) + len(department_cases) + len(course_cases) + 1}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--branded", action="store_true", help="Проверить также профиль с готовыми SVG.")
    parser.add_argument("--emblem", action="store_true", help="Проверить также две обложки с локальным гербом.")
    parser.add_argument("--official", action="store_true", help="Сверить цветной и чёрно-белый герб из оригиналов JPEG.")
    args = parser.parse_args()
    if not __debug__:
        raise SystemExit("Требуются проверки assert, запустите Python без -O.")
    variants = ["neutral", "mirea", "custom", "iippo", "coursework"]
    if args.branded:
        variants.append("branded")
    with TemporaryDirectory() as temp:
        work = Path(temp)
        for folder in ("core", "profiles", "examples"):
            shutil.copytree(ROOT / folder, work / folder)
        shutil.copy(ROOT / "lib.typ", work)
        for name in variants:
            verify(compile_pdf(work, name), name)
            print(name, "— 15 слайдов" if name == "iippo" else "— 8 слайдов")
        choices = ["yes"] if args.emblem else []
        if args.official:
            choices.extend(("black", "color"))
        for choice in choices:
            for name in ("coursework", "iippo"):
                verify(compile_pdf(work, name, emblem=choice), name, emblem=True)
                print(name, choice, "— одно изображение на титуле")
        wrapping(work)
        failures(work)


if __name__ == "__main__":
    main()
