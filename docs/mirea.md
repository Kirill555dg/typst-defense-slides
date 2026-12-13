# Профили РТУ МИРЭА

Оба макета — авторская адаптация. Для конкретной защиты сверьте выданный шаблон, методичку выпускающей кафедры и условия доклада. Параметры печатного отчёта по ГОСТ 7.32-2017 не задают оформление слайдов.

{% note info "Как выбрать макет" %}

Для учебного доклада по умолчанию используйте [презентацию с текстовыми реквизитами](_files/mirea.pdf). Если кафедра предоставила обязательный шаблон, сверяйте с ним и макет, и формат сдачи.

{% endnote %}

## Защита без символики

[Пример](https://github.com/Kirill555dg/typst-defense-slides/blob/main/examples/mirea.typ) добавляет на нейтральную обложку текстовые реквизиты. Параметр `institution` по умолчанию содержит «РТУ МИРЭА». Параметры `institute` и `department` можно опустить. Для самостоятельной темы передайте `theme`. Укажите название и автора в `cover`. Должность и имя руководителя берите из своей работы. Вуз, институт, кафедра и профиль подготовки — разные поля.

```typ
#import "@local/defense-slides:0.1.0": mirea
#let (setup, cover, slide, ..) = mirea.defense(
  institute: [Институт информационных технологий],
  department: [Кафедра инструментального и прикладного программного обеспечения],
)
#show: setup
#cover[Название работы][Студент, группа, руководитель]
#slide[Вопрос исследования][Формулировка, основания и способ проверки.]
```

Проверяйте [карточку Положения о ВКР бакалавра](https://www.mirea.ru/docs/177322/) и [Порядок ГИА](https://www.mirea.ru/docs/177338/). В редакции 1.2.1 Положения см. [п. 5.3 и разд. 6](https://www.mirea.ru/upload/iblock/07a/efq7ntewdjyg0c3uyw9wix443eg5vsx6/Polozhenie_o_VKR_bak_1.2.1_pub.pdf#page=14) о роли кафедры, [пп. 8.2–8.4](https://www.mirea.ru/upload/iblock/07a/efq7ntewdjyg0c3uyw9wix443eg5vsx6/Polozhenie_o_VKR_bak_1.2.1_pub.pdf#page=16) о докладе. [Пункт 3.5.7.1 редакции 1.4 Порядка ГИА](https://www.mirea.ru/upload/iblock/4c9/xja0jolmmbpeyb7f0pwmp63auy3nhidj/Poryadok_GIA_v_1.4_pub.pdf#page=12) регулирует форматы файлов. Пакет создаёт PDF. Обязательный экспорт в PowerPoint и проверка редактируемости выполняются отдельно. Для курсовой проверьте конкретное задание.

## Фирменный вариант Arial

Используйте [фирменный макет](https://github.com/Kirill555dg/typst-defense-slides/blob/main/examples/branded.typ), если он нужен по условиям мероприятия или согласован для защиты. Визуальный образец — [шаблон Arial из бренд-платформы](https://www.mirea.ru/upload/medialibrary/9f8/lude0no8k0l3sbm9y5vicpkao57fsayf/SHablon-dlya-prezentatsii-RTU-MIREA_Arial.rar). [Брендбук, с. 147](https://mirea.ru/upload/medialibrary/54b/ktf1qtouqwre6610j0rx15x6p636fydb/Brandbook-RTU-MIREA.pdf#page=147) описывает фирменные презентации. В нём нет основания требовать использование именно этого макета на каждой защите. Приоритет имеют актуальные требования защиты.

- Применена сетка 16:9 и вариант Arial. Размеры взяты из образца, страницы 1–2, 4–7. Обложка 32 пт, реквизиты 18 пт, рабочий заголовок 28 пт, основной текст 20 пт, номер 10 пт. Фон уже содержит логотип. Герб и второй знак не добавляйте. См. [правила применения знака](https://mirea.ru/upload/medialibrary/54b/ktf1qtouqwre6610j0rx15x6p636fydb/Brandbook-RTU-MIREA.pdf#page=30) и [охранное поле](https://mirea.ru/upload/medialibrary/54b/ktf1qtouqwre6610j0rx15x6p636fydb/Brandbook-RTU-MIREA.pdf#page=62).
- Использована [университетская палитра, с. 73](https://mirea.ru/upload/medialibrary/54b/ktf1qtouqwre6610j0rx15x6p636fydb/Brandbook-RTU-MIREA.pdf#page=73). Блоки кода по выбору профиля монохромны. Макет хранится в [brand.typ](https://github.com/Kirill555dg/typst-defense-slides/blob/main/profiles/mirea/brand.typ).
- Официальные материалы остаются у правообладателя. [Скрипт](https://github.com/Kirill555dg/typst-defense-slides/blob/main/profiles/mirea/backgrounds.py) извлекает фоны из страниц 1 и 2. Он использует Python 3 и `pdftocairo` из Poppler. Для загрузки архива также нужны curl и tar с поддержкой RAR. При изменении архива, файла, сетки или текстовых слоёв скрипт останавливается. Сверьте новый образец до изменения контрольных сумм.

Подготовьте фоны из корня репозитория. Первая команда обращается к сайту университета.

```sh
python3 profiles/mirea/backgrounds.py
typst compile --root . examples/branded.typ branded.pdf
python3 tests/check.py --branded
```

Если официальный PDF Arial уже есть, вместо первой команды используйте `python3 profiles/mirea/backgrounds.py --pdf /путь/к/arial.pdf`. Этот способ не загружает архив. Укажите `--out ./assets`, чтобы сохранить фоны в отдельном проекте. По умолчанию скрипт пишет в `examples/assets` относительно текущей папки. Прежние SVG с иным содержимым не заменяются.

```typ
#import "@local/defense-slides:0.1.0": mirea
#let (setup, cover, slide, ..) = mirea.branded(
  read("assets/cover.svg", encoding: none),
  read("assets/page.svg", encoding: none),
)
#show: setup
#cover[Название доклада][Автор, подразделение]
#slide[Название слайда][Основной материал]
```
