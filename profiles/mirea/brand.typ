// Брендбук РТУ МИРЭА 2026, с. 73 и 147 — основная палитра и вариант Arial.
// https://mirea.ru/upload/medialibrary/54b/ktf1qtouqwre6610j0rx15x6p636fydb/Brandbook-RTU-MIREA.pdf#page=147
// Сетка, размеры и области взяты из презентации Arial, с. 1–2, 4–7, ссылка в README.
#import "../../core/lib.typ": deck, neutral
#import "../../core/layout.typ": width, height, region

#let arial = (
  ..neutral, syntax: none, ink: black, accent: rgb("#355ca8"), muted: black, pale: rgb("#e6e6e6"),
  line: rgb("#5fc1cf"), body-size: 20pt, detail-size: 18pt,
  title-size: 28pt, cover-size: 32pt,
)

// Файлы передаются как bytes из проекта автора. В каталоге пакета нет
// редактируемых копий логотипа. Вариант обложки уже содержит знак.
#let branded(cover-svg, page-svg) = {
  let background(data) = place(top + left, image(data, format: "svg", width: width,
    height: height, fit: "contain"))
  let cover(style, affiliation, title, details) = {
    background(cover-svg)
    region("обложка", 189pt, 118pt, 535pt, 275pt, [
      #set par(leading: 0.49em)
      #text(size: style.cover-size, weight: "bold", fill: style.accent, title)
      #v(26pt)
      #text(size: style.detail-size, details)
    ])
  }
  let panel(style, title, source, body) = {
    background(page-svg)
    region("заголовок", 26pt, 22pt, 817pt, 74pt,
      text(size: style.title-size, weight: "bold", fill: style.accent, title))
    region("основной текст", 26pt, 106pt, 908pt, 382pt, body)
    if source != none {
      region("источник", 26pt, 504pt, 858pt, 31pt, text(size: 14pt, source))
    }
    region("номер", 918pt, 519pt, 28pt, 20pt, align(center, text(
      size: 10pt, fill: style.accent, context counter(page).display())))
  }
  deck(theme: arial, cover-layout: cover, slide-layout: panel)
}
