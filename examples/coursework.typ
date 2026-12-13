#import "../lib.typ": mirea
#import "demo.typ": demo

// Условные реквизиты. На титуле укажите свою дисциплину и руководителя.
#let records = (
  subject: [Методы анализа данных],
  student: [Иванов Иван Иванович], group: [ХХ-00-00],
  supervisor: [Петров Пётр Петрович], year: 2026,
)
#let mark = if sys.inputs.at("emblem", default: "no") == "yes" {
  image("assets/mirea-emblem.png", width: 61pt)
}
#let profile = mirea.coursework(..records, emblem: mark)
#demo(profile, details: [Учебный пример. Данные и реквизиты вымышлены.])
