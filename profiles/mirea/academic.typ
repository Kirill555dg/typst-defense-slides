// Общая геометрия открывающего слайда. Состав и порядок доклада определяет профиль.
#import "../../core/lib.typ": neutral, region

#let school = (
  university: [МИРЭА – Российский технологический университет],
  institute: [Институт информационных технологий],
  department: [Кафедра инструментального и прикладного программного обеспечения],
  city: [Москва],
)

#let academic = (
  ..neutral, ink: rgb("#182C45"), muted: rgb("#42586F"),
  accent: rgb("#154C91"), line: rgb("#B3CDE6"), pale: rgb("#EAF3FA"),
  body-size: 20pt, detail-size: 17pt, title-size: 31pt, cover-size: 30pt,
)

#let institution(s, university, institute, department, emblem) = {
  if emblem != none {
    region("герб", 50pt, 36pt, 63pt, 85pt, align(center, emblem))
  }
  let x = if emblem == none { 45pt } else { 147pt }
  region("вуз и подразделения", x, 29pt, 918pt - x, 106pt, [
    #set par(leading: 0.43em)
    #text(size: s.detail-size)[*#university* \ #institute \ #department]
  ])
  place(top + left, dx: 45pt, dy: 141pt, line(length: 870pt, stroke: 1pt + s.line))
}

#let authors(s, group, student, supervisor-line, city, year, details) = {
  region("автор и руководитель", 45pt, 372pt, 870pt, 104pt, [
    #set text(size: s.detail-size)
    #grid(columns: (1fr, 1fr), column-gutter: 32pt,
      [*Студент группы #group* \ #student],
      [*Руководитель* \ #supervisor-line])
  ])
  region("место и год", 45pt, 493pt, 870pt, 35pt, [
    #set text(size: 16pt, fill: s.muted)
    #city #year #h(1fr) #details
  ])
}
