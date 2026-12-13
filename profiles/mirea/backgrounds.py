#!/usr/bin/env python3
"""Получить фоны из шаблона РТУ МИРЭА Arial для профиля mirea.branded."""
import argparse
import hashlib
from pathlib import Path
import shutil
import subprocess as sp
import tempfile
import xml.etree.ElementTree as ET

URL = 'https://www.mirea.ru/upload/medialibrary/9f8/lude0no8k0l3sbm9y5vicpkao57fsayf/SHablon-dlya-prezentatsii-RTU-MIREA_Arial.rar'
DIGEST = '971201571a3223f9327bfcf60a9370d8d8d2b5e9b2e52a7fc125afb3ad3909fb'
ARCHIVE_DIGEST = 'acafc32f9452acf88bd1134bc9a261cb802127cd3b89593e6f229bebbd0f5d62'
SVG = 'http://www.w3.org/2000/svg'
XLINK = 'http://www.w3.org/1999/xlink'


def background(pdf, number, out):
    # Берём графику из двух макетов. Текст примера и номер заменит Typst.
    sp.run(['pdftocairo', '-svg', '-f', str(number), '-l', str(number), str(pdf), str(out)], check=True)
    ET.register_namespace('', SVG)
    ET.register_namespace('xlink', XLINK)
    tree = ET.parse(out)
    root = tree.getroot()
    if root.get('viewBox') != '0 0 960 540':
        raise SystemExit('Изменилась геометрия макета. Сверьте его с брендбуком.')
    glyphs = 0
    for parent in list(root.iter()):
        for elem in list(parent):
            ref = elem.get('{' + XLINK + '}href', '')
            if ref.startswith('#glyph'):
                glyphs += 1
                # Сохраняем фирменный слоган внизу обложки.
                if number == 1 and float(elem.get('y', '0')) > 450:
                    continue
                parent.remove(elem)
    if glyphs != {1: 86, 2: 24}[number]:
        raise SystemExit('Проверьте версию Poppler и текстовые слои в исходном макете.')
    tree.write(out, encoding='UTF-8', xml_declaration=True)


def download(tmp):
    archive = tmp / 'arial.rar'
    sp.run(['curl', '-fsSL', '--proto', '=https', '--proto-redir', '=https',
            '--max-time', '90', URL, '-o', str(archive)], check=True)
    if hashlib.sha256(archive.read_bytes()).hexdigest() != ARCHIVE_DIGEST:
        raise SystemExit('Файл университета изменился. Уточните редакцию перед распаковкой.')
    pdf = tmp / 'arial.pdf'
    with pdf.open('wb') as stream:
        sp.run([shutil.which('bsdtar') or 'tar', '-xOf', str(archive), '*.pdf'],
               stdout=stream, check=True)
    return pdf


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--pdf', type=Path, help='Исходный PDF Arial. Отключает загрузку.')
    parser.add_argument('--out', type=Path, default=Path('examples/assets'),
                        help='Каталог для двух файлов SVG. По умолчанию examples/assets.')
    args = parser.parse_args()
    names = ('cover.svg', 'page.svg')
    with tempfile.TemporaryDirectory() as temp:
        tmp = Path(temp)
        pdf = args.pdf if args.pdf is not None else download(tmp)
        if hashlib.sha256(pdf.read_bytes()).hexdigest() != DIGEST:
            raise SystemExit('Изменилась редакция PDF. Сверьте её с брендбуком.')
        for i, name in enumerate(names, 1):
            background(pdf, i, tmp / name)
        args.out.mkdir(exist_ok=True, parents=True)
        for name in names:
            dest = args.out / name
            if dest.is_symlink() or (dest.exists() and dest.read_bytes() != (tmp / name).read_bytes()):
                raise SystemExit(f'Файл {dest} уже существует. Выберите другой каталог через --out.')
        for name in names:
            dest = args.out / name
            if not dest.exists():
                with dest.open('xb') as stream:
                    stream.write((tmp / name).read_bytes())
            print(dest)


if __name__ == '__main__':
    main()
