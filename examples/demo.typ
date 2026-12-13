// Две серии из учебного отчёта. Набор общий для всех тем.
// https://kirill555dg.github.io/typst-gost-7-32/atlas.html
#let sample = json("series.json")
// Контроль сценария защищает выводы от смены исходных чисел или порядка серий.
#assert(sample.map(x => (x.name, x.total, x.ok)) == (("Первая", 800, 784), ("Вторая", 200, 176)),
  message: "Изменились данные серий. Сверьте расчёт и выводы доклада с отчётом.")
#let ratio(x) = 100 * x.ok / x.total
#let total = sample.map(x => x.total).sum()
#let ok = sample.map(x => x.ok).sum()
#let percent = 100 * ok / total
#let average = sample.map(ratio).sum() / sample.len()
#let err(x) = x.total - x.ok
#let failed = sample.map(err).sum()
#let gap = percent - average
#assert.eq((total, ok, percent, average, gap), (1000, 960, 96, 93, 3))
#let series = sample.map(x => ([#x.name серия], ratio(x)))
#let caption = [Учебный пример. Все данные вымышлены.]

#let topic = [Оценка общей доли успешных запросов в~сериях разного~объёма]

// В открытых примерах герб не распространяется. Оригиналы и выбор носителя — docs/symbols.md.
#let badge(choice) = {
  let files = (
    yes: "assets/mirea-emblem.png",
    black: "assets/MIREA_Gerb_Black.jpg",
    color: "assets/MIREA_Gerb_Colour.jpg",
  )
  if choice != "no" {
    assert(choice in files, message: "Допустимые варианты emblem — no, yes, black, color.")
    image(files.at(choice), width: 61pt)
  }
}

#let shared(profile) = {
  let (slide, theme, columns, metric, chain, bars, code, ..) = profile
  let question() = slide([Можно ли усреднить доли двух серий?], source: caption)[
    В первой серии доля успешных ответов выше.
    Чтобы оценить общий результат, нужно знать, сколько запросов было в каждой серии.
    #v(35pt)
    #bars(..series)
    #v(34pt)
    #columns[
      #metric[#average~%][Среднее арифметическое долей]
    ][
      *Вопрос исследования*\
      Как изменится ответ, если в первой серии вчетверо больше запросов?
    ]
  ]

  let protocol() = slide([Каждый запрос учитываем один раз], source: [Схема подсчёта для учебного примера.])[
    Повторный запрос учитываем отдельно.
    Образец задаём до отправки.
    #v(30pt)
    #chain[Проверить срок\ ответа][Проверить код\ HTTP][Сверить данные\ в JSON]
    #v(35pt)
    #columns[
      *Успех*\
      За две секунды пришёл ответ HTTP 200 с объектом JSON в UTF-8.
      Поле совпало с образцом.
    ][
      *Ошибка*\
      Первое нарушение прерывает проверку.
      Даже верный ответ через три секунды считается ошибкой.
    ]
  ]

  let summary() = slide([На первую серию приходится 80~% запросов], source: caption)[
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

  let pooled = [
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
      Обе серии получили по 50~% веса, хотя первая содержит вчетверо больше запросов.
    ][
      *Что изменилось?*\
      Теперь обе серии влияют на результат пропорционально числу запросов.
    ]
  ]
  let calculation() = slide([Доля успешных ответов равна #percent~%], source: [Расчёт по двум учебным сериям.], pooled)

  let program() = slide([При расчёте проверяем исходные числа], source: [Python 3. Значения из таблицы результатов.])[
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
      Для пустой выборки доля не определена.
      Число успехов должно лежать в пределах от нуля до числа запросов.
    ]
    #v(17pt)
    #code(color: false, raw(">>> round(rate(" + str(ok) + ", " + str(total) + "))\n" + str(percent), block: true))
  ]

  let control() = slide([Проверка по числу ошибок\ даёт тот же результат], source: caption)[
    #bars(limit: 30, unit: [шт.], ..sample.map(x => ([#x.name серия], err(x))))
    #v(36pt)
    #text(size: 24pt, weight: "bold", fill: theme.accent)[Контрольный расчёт]
    #v(9pt)
    Из #total запросов ошибкой завершились #failed.
    Доля ошибок равна #(100 * failed / total)~%.
    На успешные запросы остаётся #percent~%, что совпадает с результатом прямого подсчёта.
  ]

  let conclusions() = slide[Для оценки важен размер каждой серии][
    #columns[
      #metric[#percent~%][Доля успешных ответов в обеих сериях]
    ][
      #metric[#gap~п.~п.][Занижение при равном весе двух серий]
    ]
    #v(34pt)
    #line(length: 100%, stroke: 1pt + theme.line)
    #v(10pt)
    *Граница вывода*\
    Обе оценки совпадут, если равны объёмы серий или доли успехов.
    По вымышленным данным нельзя судить о надёжности действующего сервиса.
  ]

  (question: question, protocol: protocol, summary: summary, calculation: calculation, program: program, control: control, conclusions: conclusions, pooled: pooled)
}

#let demo(profile, details: [
    Учебный пример · И. О. Фамилия, ХХ-00-00\
    Руководитель — И. О. Фамилия
  ]) = {
  let (setup, cover, ..) = profile
  let (question, protocol, summary, calculation, program, control, conclusions, ..) = shared(profile)
  show: setup
  cover(topic, details)

  question()
  protocol()
  summary()
  calculation()
  program()
  control()
  conclusions()
}
