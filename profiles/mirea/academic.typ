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

// Вуз, институт и кафедра образуют единый блок, в том числе при переносе.
// Центры блока и герба лежат на одной оси, левый край совпадает с краем темы.
#let institution(s, university, institute, department, emblem) = context {
  let left-edge = 45pt
  let width = 870pt
  let rule = 141pt
  let axis = (rule - 0.5pt) / 2
  let offset = 0pt
  if emblem != none {
    let mark = measure(emblem, width: width)
    // Брендбук РТУ МИРЭА, с. 17. Охранное поле со всех сторон — 2/5 ширины.
    // https://mirea.ru/upload/medialibrary/54b/ktf1qtouqwre6610j0rx15x6p636fydb/Brandbook-RTU-MIREA.pdf#page=17
    let clearance = 2 * mark.width / 5
    let y = axis - mark.height / 2
    assert(mark.width > 0pt and mark.height > 0pt and y >= clearance and left-edge >= clearance,
      message: "Недостаточно места для герба и его охранного поля. Уменьшите ширину изображения.")
    offset = mark.width + calc.max(clearance, 28pt)
    region("герб", left-edge, y, width, mark.height, emblem)
  }
  let label = [
    #set par(leading: 0.45em)
    #set text(size: s.detail-size, top-edge: "bounds", bottom-edge: "bounds")
    *#university* \ #institute \ #department
  ]
  let extent = measure(label, width: width - offset)
  let height-limit = 106pt
  region("вуз и подразделения", left-edge + offset, axis - calc.min(height-limit, extent.height) / 2,
    width - offset, height-limit, label)
  place(top + left, dx: left-edge, dy: rule, line(length: width, stroke: 1pt + s.line))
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
