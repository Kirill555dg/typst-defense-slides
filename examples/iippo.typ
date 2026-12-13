#import "../lib.typ": mirea
#let records = (
  student: [Иванов Иван Иванович], group: [ХХ-00-00],
  supervisor: [Петров Пётр Петрович],
  degree: [кандидат технических наук], rank: [доцент], year: 2026,
)
#let mark = if sys.inputs.at("emblem", default: "no") == "yes" {
  image("assets/mirea-emblem.png", width: 61pt)
}
#import "demo.typ": topic, shared, sample, total, average, ratio, caption
#let profile = mirea.iippo(..records, emblem: mark)
#let (setup, cover, slide, sequence, finish, theme, columns, chain, ..) = profile
#let (question, protocol, summary, pooled, program, control, conclusions, ..) = shared(profile)
#show: setup

#cover(topic)[Учебный пример. Данные и реквизиты вымышлены.]

#sequence([Постановка задачи], source: caption)[
  #text(size: 25pt, weight: "bold")[Какой показатель нужен для сводного отчёта?]

  Веб-сервис обрабатывает запросы из двух серий разного объёма. Отчёт должен
  показать, какая часть всех запросов завершилась успешно.
  #v(26pt)
  #columns[
    *Объект*\
    Результаты проверки ответов веб-сервиса.
  ][
    *Предмет*\
    Влияние размера серии на общую долю успехов.
  ]
][
  *Цель* — определить общую долю успехов и оценить ошибку при равном весе двух серий.
  #v(24pt)
  #chain[Установить критерий успеха][Сравнить способы расчёта][Проверить условия совпадения]
  #v(24pt)
  В учебном журнале 40 пар пакетов. Первый пакет каждой пары содержит 20 запросов, второй — пять.
]

#question()
#protocol()
#summary()

#sequence([Математическая модель], source: caption)[
  *Равные веса серий.* Выбираем одну из двух серий с вероятностью 50~%, затем случайный запрос из выбранной серии.
  #v(14pt)
  #text(size: 32pt, fill: theme.accent)[
    $ m = (p_1 + p_2) / 2 = (#ratio(sample.first())% + #ratio(sample.last())%) / 2 = #average% $
  ]
  #v(13pt)
  Здесь $p_1$ и $p_2$ — доли успешных запросов в первой и второй сериях.
  У каждого запроса малой серии выше вероятность попасть в выборку.
][#pooled]

#slide([Объём серии определяет её вес], source: caption)[
  #let first-weight = 100 * sample.first().total / total
  #let band(label, weight) = [
    #label
    #v(5pt)
    #grid(columns: (weight * 1fr, (100 - weight) * 1fr),
      block(width: 100%, fill: theme.accent, inset: 14pt,
        align(center, text(fill: white, weight: "bold")[#weight~%])),
      block(width: 100%, fill: theme.pale, inset: 14pt,
        align(center, strong([#(100 - weight)~%]))))
  ]
  #band([Равный вес серий], 50)
  #v(23pt)
  #band([Равный вес запросов], first-weight)
  #v(22pt)
  Слева — первая серия, справа — вторая. При выборе случайного запроса из всего журнала вероятность попасть в первую серию равна #first-weight~%.
]

#program()
#control()

#slide([Когда оценки совпадают], source: [Разность взвешенного и простого среднего для двух непустых серий.])[
  Обозначим объёмы серий через $n_1$ и $n_2$. Вычтем простое среднее $m$
  из доли успехов по всем запросам $p$.
  #v(18pt)
  #text(size: 32pt, fill: theme.accent)[
    $ p - m = ((n_1 - n_2)(p_1 - p_2)) / (2(n_1 + n_2)) $
  ]
  #v(20pt)
  #columns[
    *Равные объёмы*\
    При $n_1 = n_2$ каждой серии в обоих расчётах достаётся половина веса.
  ][
    *Равные доли*\
    При $p_1 = p_2$ изменение весов не влияет на результат.
  ]
]

#slide[Какие данные сохранять для сводного отчёта][
  Для каждой серии сохраняем два целых числа — количество запросов и количество успешных ответов.
  #v(22pt)
  #chain[Сложить числа успехов][Сложить объёмы серий][Разделить суммы]
  #v(24pt)
  *Зачем хранить исходные числа*\
  Если остались только округлённые проценты, восстановить точную долю успехов по всем сериям удастся не всегда.
]

#conclusions()
#finish()
