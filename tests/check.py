#!/usr/bin/env python3
"""Проверка всех демонстраций и ожидаемых ошибок. Только стандартная библиотека."""
from pathlib import Path
import argparse
import json
import shutil
import subprocess as sp
from tempfile import TemporaryDirectory
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[1]
DECK = '''#import "../lib.typ": *
#let (setup, cover, slide, columns, chain, bars, ..) = deck()
#show: setup
'''


def compile_pdf(work, name, expected=None):
    out = work / (name + ".pdf")
    result = sp.run(["typst", "compile", "--creation-timestamp", "1767225600", "--root", str(work),
                     str(work / "examples" / (name + ".typ")), str(out)],
                    text=True, capture_output=True)
    if expected is not None:
        assert result.returncode and expected in result.stderr, (name, expected, result.stderr)
    else:
        assert not result.returncode and not result.stderr.strip(), (name, result.stderr)
        return out


def verify(file, variant):
    data = sp.check_output(["pdftotext", "-bbox", str(file), "-"])
    root = ET.fromstring(data)
    slides = root.findall(".//{*}page")
    assert len(slides) == 8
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
    assert ("Институт информационных технологий" in text[0]) == (variant == "mirea")
    assert "98 %" in text[1] and "88 %" in text[1] and "93 %" in text[1]
    table = " ".join(text[3].split())
    assert "Первая 800 784 16 98 %" in table and "Вторая 200 176 24 88 %" in table
    assert "1000" in text[3] and "960" in text[3] and "96 %" in text[4]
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
    path = work / "examples" / "series.json"
    changed = json.loads(path.read_text())
    changed[0]["ok"] -= 1
    path.write_text(json.dumps(changed, ensure_ascii=False))
    compile_pdf(work, "neutral", "Изменились данные серий")
    print(f"Ожидаемые ошибки — {len(cases) + 1}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--branded", action="store_true", help="Проверить также профиль с готовыми SVG.")
    args = parser.parse_args()
    if not __debug__:
        raise SystemExit("Требуются проверки assert, запустите Python без -O.")
    variants = ["neutral", "mirea", "custom"]
    if args.branded:
        variants.append("branded")
    with TemporaryDirectory() as temp:
        work = Path(temp)
        for folder in ("core", "profiles", "examples"):
            shutil.copytree(ROOT / folder, work / folder)
        shutil.copy(ROOT / "lib.typ", work)
        for name in variants:
            verify(compile_pdf(work, name), name)
            print(name, "— 8 слайдов")
        failures(work)


if __name__ == "__main__":
    main()
