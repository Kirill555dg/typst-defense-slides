# Презентации для защиты на Typst

Небольшой набор макетов и компонентов для [Touying](https://typst.app/universe/package/touying/). В комплект входят нейтральная тема для научного доклада, пример своей темы и четыре варианта для РТУ МИРЭА. Один и тот же доклад демонстрирует их различия.

Откройте [нейтральный доклад](_files/neutral.pdf), [пример с реквизитами РТУ МИРЭА](_files/mirea.pdf) или [авторскую тему](_files/custom.pdf). Каждый файл содержит восемь слайдов. Перейдите к [карте примеров](gallery.md), чтобы сопоставить страницы с кодом.

Для защиты курсовой выберите [белую обложку с дисциплиной](_files/coursework.pdf). Опциональный герб размещается только на титуле. См. [профиль курсовой](mirea.md#coursework).

Для бакалаврской защиты по методичке ИиППО откройте [отдельный пример на 15 слайдах](_files/iippo.pdf) и [правила кафедры](mirea.md#iippo). Доклад использует тот же набор данных и выделяет две пары продолжений.

## Первый запуск

Скачайте [исходники](https://github.com/Kirill555dg/typst-defense-slides) и перейдите в каталог проекта.

Проверено с Typst 0.14.2, Touying 0.7.3 и Arial. При первом запуске Typst загружает зависимости Touying. Шрифты в поставку не входят.

Из корня репозитория выполните команды для нужных вариантов.

```sh
typst fonts | grep -Fx Arial
typst compile --root . examples/neutral.typ neutral.pdf
typst compile --root . examples/mirea.typ mirea.pdf
typst compile --root . examples/coursework.typ coursework.pdf
typst compile --root . examples/iippo.typ iippo.pdf
typst compile --root . examples/custom.typ custom.pdf
```

[Фирменный вариант](mirea.md) использует два фона университетского макета. Оба SVG создаются локально только по отдельной команде.

## Собственный проект

Для локальной установки на macOS или Linux выполните `./install.sh`. Установщик копирует код, тему подсветки и лицензию в [каталог пакетов Typst](https://github.com/typst/packages#local-packages). Для другого пути задайте `TYPST_PACKAGE_PATH`. Установщик откажется заменить отличающуюся копию той же версии.

Создайте файл `main.typ`.

```typ
#import "@local/defense-slides:0.1.1": deck
#let (setup, cover, slide, chain, ..) = deck()
#show: setup

#cover[Сравнение двух серий запросов][Учебный пример]
#slide([Критерий успеха определён до начала измерений], source: [Схема эксперимента.])[
  #chain[Отправить запрос][Сравнить ответ с образцом][Записать исход]
]
```

Соберите его командой `typst compile main.typ slides.pdf`. Если нужны автономные исходники, положите рядом с проектом каталог [core](https://github.com/Kirill555dg/typst-defense-slides/blob/main/core/lib.typ) целиком и укажите `#import "core/lib.typ": deck`. Для передачи на другую машину проверьте наличие зависимостей Touying и выбранной гарнитуры.

## Локальные настройки

Две строки изменяют цвет акцента и кегль заголовка только в этой презентации. Остальные параметры берутся из нейтральной темы. Подключите `neutral` вместе с `deck` и замените исходную строку разбора полей на следующие две.

```typ
#let local = (..neutral, accent: rgb("#704673"), title-size: 28pt)
#let (setup, cover, slide, chain, ..) = deck(theme: local)
```

[Изменение одного слайда, собственные макеты и параметры компонентов](options.md).

## Где менять оформление

- [Ядро](https://github.com/Kirill555dg/typst-defense-slides/blob/main/core/lib.typ) настраивает Touying. Оно не импортирует профили. [Внешняя точка входа](https://github.com/Kirill555dg/typst-defense-slides/blob/main/lib.typ) даёт доступ к ядру и модулю `mirea`.
- [Тема и сетка](https://github.com/Kirill555dg/typst-defense-slides/blob/main/core/layout.typ) задают размеры, цвета и положение текста на холсте 960 × 540 пт. Это параметры авторской темы. Их можно заменить.
- [Элементы слайдов](https://github.com/Kirill555dg/typst-defense-slides/blob/main/core/figures.typ) добавляют метрики, две колонки, цепочки действий, полосовые диаграммы и код. Внутри слайда доступны штатные формулы, таблицы и изображения Typst.
- [Пример переопределения темы](https://github.com/Kirill555dg/typst-defense-slides/blob/main/examples/custom.typ) меняет палитру, обложку, расположение заголовка и номера. Оставьте неизменёнными функции, которые вас устраивают.
- [Учебный доклад](https://github.com/Kirill555dg/typst-defense-slides/blob/main/examples/demo.typ) содержит общие слайды всех вариантов. Числа вымышлены. При переносе конструкции замените данные, авторов, выводы и ссылки.
- [Карта примеров](gallery.md) показывает, на какой странице искать каждый приём, какие параметры доступны и что проверить после изменений.
