// 16:9. Все размеры в пунктах — решение этого макета.
#let width = 960pt
#let height = 540pt

#let neutral = (
  font: "Arial", syntax: read("contrast.tmTheme", encoding: none),
  ink: rgb("#112D41"), muted: rgb("#425D6B"), accent: rgb("#006D68"),
  line: rgb("#B2C9CE"), pale: rgb("#EBF4F4"),
  cover-ink: rgb("#123046"), contour: rgb("#72DDD1"),
  title-size: 30pt, cover-size: 39pt, body-size: 21pt, detail-size: 17pt,
)

// measure учитывает высоту после переноса. Произвольные place и move
// за границами блока дополнительно проверяют в экспортированном PDF.
// https://typst.app/docs/reference/layout/measure/
#let region(name, x, y, w, h, body) = {
  assert(x >= 0pt and y >= 0pt and x + w <= width and y + h <= height,
    message: "Область за пределами слайда — " + name)
  place(top + left, dx: x, dy: y, context {
    let area = measure(body, width: w)
    assert(area.height <= h and area.width <= w + 0.1pt,
      message: "Переполнение области «" + name + "» на слайде " + str(here().page())
      + ". Сократите текст или разделите слайд.")
    block(width: w, body)
  })
}

#let neutral-cover(style, affiliation, title, details) = {
  place(top + left, rect(width: width, height: height, fill: style.cover-ink))
  // Отдельная область справа. Волны не заходят на текст, сохраняются векторными.
  for i in range(37) {
    let z = i / 36
    place(top + left, curve(
      curve.move((615pt + z * 338pt, height)),
      curve.cubic((620pt + z * 75pt, 300pt), (940pt - z * 140pt, 270pt), (670pt + z * 284pt, 0pt)),
      stroke: (0.7pt + z * 0.6pt) + style.contour,
    ))
  }
  region("принадлежность", 46pt, 38pt, 545pt, 109pt,
    text(fill: style.contour, size: style.detail-size, affiliation))
  region("заголовок обложки", 46pt, 181pt, 553pt, 190pt, [
    #set par(leading: 0.34em)
    #text(fill: white, size: style.cover-size, weight: "bold", title)
  ])
  region("автор", 46pt, 388pt, 545pt, 125pt, [
    #line(length: 55pt, stroke: 3pt + style.contour)
    #v(8pt)
    #text(fill: white, size: style.detail-size, details)
  ])
}

#let neutral-page(style, title, source, body) = {
  region("заголовок", 42pt, 30pt, 876pt, 77pt, [
    #set par(leading: 0.35em)
    #text(fill: style.ink, size: style.title-size, weight: "bold", title)
  ])
  place(top + left, dx: 42pt, dy: 110pt, line(length: 876pt, stroke: 1pt + style.line))
  place(top + left, dx: 42pt, dy: 110pt, line(length: 53pt, stroke: 3pt + style.accent))
  region("основной текст", 42pt, 136pt, 876pt, 336pt, body)
  if source != none {
    region("источник", 42pt, 488pt, 778pt, 43pt, text(size: 14pt, fill: style.muted, source))
  }
  region("номер", 837pt, 496pt, 81pt, 33pt, align(right, text(
    size: 15pt, fill: style.accent, weight: "bold",
    context counter(page).display("1 / 1", both: true),
  )))
}
