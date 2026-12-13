// Все серии условные. Для смены темы достаточно заменить аргумент demo.
// Числа и подписи получены из одного набора, общий для всех тем результат — 95 %.
#let sample = (
  (name: [Первая], total: 100, ok: 98),
  (name: [Вторая], total: 300, ok: 282),
)
#let ratio(x) = 100 * x.ok / x.total
#let total = sample.map(x => x.total).sum()
#let ok = sample.map(x => x.ok).sum()
#let percent = 100 * ok / total
#let average = sample.map(ratio).sum() / sample.len()
#let err(x) = x.total - x.ok
#let series = sample.map(x => ([#x.name серия], ratio(x)))
#let caption = [Учебный пример. Все данные вымышлены.]

#let demo(profile) = {
  let (setup, cover, slide, theme, columns, metric, chain, bars, code) = profile
  show: setup
  cover[Как объединить результаты двух серий запросов][
    Учебный пример на вымышленных данных\
    И. О. Фамилия · Группа ХХ-00-00\
    Руководитель — И. О. Фамилия
  ]

  slide([Можно ли усреднить доли двух серий?], source: caption)[
    В первой серии доля успешных ответов выше. Чтобы оценить общий результат,
    нужно знать, сколько запросов было в каждой серии.
    #v(35pt)
    #bars(..series)
    #v(34pt)
    #columns[
      #metric[#average~%][Среднее арифметическое долей]
    ][
      *Вопрос исследования*\
      Как изменится ответ, если во второй серии втрое больше запросов?
    ]
  ]

  slide([Каждый запрос учитываем один раз], source: [Схема подсчёта для учебного примера.])[
    Успешным считаем запрос, для которого сервис вернул ожидаемый результат.
    #v(30pt)
    #chain[Отправить запрос][Сопоставить ответ\ с образцом][Записать исход]
    #v(35pt)
    #columns[
      *Успех*\
      Код ответа и данные совпадают с заранее заданным образцом.
    ][
      *Ошибка*\
      Сервис не ответил вовремя или результат отличается от образца.
    ]
  ]

  slide([Вторая серия даёт три четверти всех запросов], source: caption)[
    #table(
      columns: (1.2fr, 1fr, 1fr, 1fr, 1fr),
      align: (left, right, right, right, right),
      stroke: (rest: none, bottom: 1pt + theme.line),
      inset: (x: 10pt, y: 13pt),
      fill: (x, y) => if y == 0 { theme.pale },
      table.header([*Серия*], [*Запросы*], [*Успехи*], [*Ошибки*], [*Доля успеха*]),
      ..sample.map(x => (x.name, str(x.total), str(x.ok), str(err(x)), [#ratio(x)~%])).flatten(),
    )
    #v(23pt)
    #columns[
      #metric[#total][Всего запросов]
    ][
      #metric[#ok][Ожидаемый ответ получен]
    ]
  ]

  slide([Доля успешных ответов равна #percent~%], source: [Расчёт по двум учебным сериям.])[
    Общее число успешных ответов делим на число запросов в обеих сериях.
    #v(22pt)
    #align(center)[
      #text(size: 34pt, fill: theme.accent)[
        $ p = (#sample.first().ok + #sample.last().ok) / (#sample.first().total + #sample.last().total) = #ok / #total = #percent% $
      ]
    ]
    #v(23pt)
    #columns[
      *Почему получилось #average~%?*\
      В первом расчёте обе серии имели равный вес, хотя первая втрое меньше второй.
    ][
      *Что изменилось?*\
      Теперь обе серии влияют на результат пропорционально числу запросов.
    ]
  ]

  slide([При расчёте проверяем исходные числа], source: [Python 3. Значения из таблицы результатов.])[
    #columns(ratio: 60%)[
      #code[
```python
def rate(ok, total):
    if total <= 0 or not 0 <= ok <= total:
        raise ValueError("counts")
    return 100 * ok / total
```
      ]
    ][
      Для пустой выборки доля не определена. Число успехов должно лежать в пределах от нуля до числа запросов.
    ]
    #v(17pt)
    #code(color: false, raw(">>> round(rate(" + str(ok) + ", " + str(total) + "))\n" + str(percent), block: true))
  ]

  slide([Число ошибок выросло в девять раз,\ а доля ошибок — в три раза], source: caption)[
    #bars(limit: 20, unit: [шт.], ..sample.map(x => ([#x.name серия], err(x))))
    #v(36pt)
    #text(size: 24pt, weight: "bold", fill: theme.accent)[Что означает разница]
    #v(9pt)
    В первой серии ошибкой завершились 2 запроса из 100, во второй — 18 из 300. Доля ошибок выросла с~2~% до~6~%. При сравнении по числу ошибок теряется разница в объёме серий.
  ]

  slide[Для оценки важен размер каждой серии][
    #columns[
      #metric[#percent~%][Доля успешных ответов в обеих сериях]
    ][
      #metric[#(average - percent)~п.~п.][Завышение при усреднении долей без учёта размера серий]
    ]
    #v(34pt)
    #line(length: 100%, stroke: 1pt + theme.line)
    #v(10pt)
    *Граница вывода*\
    Расчёт относится только к двум сериям. Для прогноза при другой нагрузке нужны новые измерения.
  ]
}
