#import "../lib.typ": mirea
#import "demo.typ": demo, badge

// Условные реквизиты. На титуле укажите свою дисциплину и руководителя.
#let records = (
  subject: [Методы анализа данных],
  student: [Иванов Иван Иванович], group: [ХХ-00-00],
  supervisor: [Петров Пётр Петрович], year: 2026,
)
#let mark = badge(sys.inputs.at("emblem", default: "no"))
#let profile = mirea.coursework(..records, emblem: mark)
#demo(profile, details: [Учебный пример. Данные и реквизиты вымышлены.])
