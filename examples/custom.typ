#import "../core/lib.typ": deck, neutral, region
#import "demo.typ": demo

// Допустимо заменить любую из двух функций-макетов независимо от палитры.
#let cover(style, affiliation, title, details) = align(center, [
  #v(54pt)
  #text(fill: style.accent, size: 18pt, affiliation)
  #v(85pt)
  #block(width: 780pt)[#text(weight: "bold", size: style.cover-size, title)]
  #v(35pt)
  #line(length: 84pt, stroke: style.accent + 3pt)
  #v(21pt)
  #text(size: style.detail-size, details)
])
#let panel(style, title, source, body) = {
  place(top + left, rect(width: 14pt, height: 540pt, fill: style.accent))
  region("заголовок", 50pt, 29pt, 799pt, 81pt,
    text(size: style.title-size, weight: "bold", title))
  region("номер", 860pt, 33pt, 63pt, 28pt, align(right, text(
    size: style.detail-size, fill: style.accent,
    context counter(page).display("01"),
  )))
  region("основной текст", 50pt, 136pt, 870pt, 336pt, body)
  if source != none {
    region("источник", 50pt, 489pt, 870pt, 40pt, text(size: 14pt, fill: style.muted, source))
  }
}

#let plum = (
  ..neutral, ink: rgb("#30273F"), accent: rgb("#704673"),
  pale: rgb("#F3EDF5"), line: rgb("#CDBCD1"), muted: rgb("#594A5F"),
)
#demo(deck(theme: plum, affiliation: [Семинар по анализу данных], cover-layout: cover, slide-layout: panel))
