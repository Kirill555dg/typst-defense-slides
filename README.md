# Defense Slides для Typst

Научные доклады и защита учебных работ на [Touying](https://typst.app/universe/package/touying/). Один исходник можно собрать в нейтральной теме, с реквизитами РТУ МИРЭА или в собственном оформлении.

[Документация](https://kirill555dg.github.io/typst-defense-slides/) · [Карта примеров](docs/gallery.md) · [Нейтральный PDF](docs/_files/neutral.pdf) · [МИРЭА](docs/_files/mirea.pdf) · [Авторская тема](docs/_files/custom.pdf)

[Курсовая работа](docs/_files/coursework.pdf) — белая обложка с дисциплиной, темой и реквизитами. Сборка без герба — `typst compile --root . examples/coursework.typ coursework.pdf`. [Выбор герба, логотипа и цвета](docs/symbols.md).

[Защита бакалавра ИиППО](docs/_files/iippo.pdf) — отдельная демонстрация из 15 слайдов с буквенной нумерацией. [Требования кафедры, локальные настройки и сборка с гербом](docs/mirea.md). Быстрая сборка без герба — `typst compile --root . examples/iippo.typ iippo.pdf`.

## Быстрый старт

Из корня репозитория выполните `typst compile --root . examples/neutral.typ slides.pdf`. Проверено с Typst 0.14.2, Touying 0.7.3 и Arial. Для установки в каталог локальных пакетов на macOS или Linux выполните `./install.sh`.

```typ
#import "@local/defense-slides:0.1.2": deck, neutral
#let local = (..neutral, accent: rgb("#704673"), title-size: 28pt)
#let (setup, cover, slide, ..) = deck(theme: local)
#show: setup
#cover[Сравнение двух серий запросов][Учебный пример]
#slide[Результат][В 960 случаях из 1000 получен ожидаемый ответ.]
```

Две строки `#let` изменяют акцент и кегль только в вашем проекте. Смотрите [параметры темы](docs/options.md), [профили МИРЭА и подготовку фирменного макета](docs/mirea.md), [проверки](docs/checks.md).

## Связанные проекты

- [typst-gost-7-32](https://github.com/Kirill555dg/typst-gost-7-32) для печатных отчётов.
- [typst-office](https://github.com/Kirill555dg/typst-office) для проверки PDF.

[MIT](LICENSE) для собственного кода и документации. Официальные материалы университета и шрифты в поставку не входят.
