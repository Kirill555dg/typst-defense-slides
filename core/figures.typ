// Компоненты занимают доступную ширину. Для одноразовой композиции можно
// свободно смешивать эти функции с grid, table, image и формулами Typst.
#let columns(left, right, ratio: 50%) = {
  assert(ratio > 0% and ratio < 100%, message: "Доля первой колонки должна быть между 0 и 100 %.")
  grid(columns: (ratio * 1fr, (100% - ratio) * 1fr), column-gutter: 34pt, left, right)
}

#let metric(style, value, caption) = stack(
  spacing: 12pt,
  text(size: 53pt, weight: "bold", fill: style.accent, value),
  text(size: style.detail-size, fill: style.muted, caption),
)

#let arrow(color) = box(width: 43pt, height: 14pt, {
  place(left + horizon, line(length: 37pt, stroke: 2pt + color))
  place(right + horizon, polygon((0pt, 0pt), (11pt, 7pt), (0pt, 14pt), fill: color))
})

// Однонаправленная цепочка. Развилки и обратные связи требуют отдельной схемы.
#let chain(style, ..steps) = {
  let seq = steps.pos()
  assert(seq.len() in (2, 3, 4), message: "Покажите от двух до четырёх этапов.")
  let cells = ()
  for (i, label) in seq.enumerate() {
    if i != 0 { cells.push(arrow(style.accent)) }
    cells.push(block(width: 100%, inset: (x: 8pt, y: 17pt),
      fill: style.pale, stroke: 1pt + style.line,
      align(center, text(weight: "bold", size: style.detail-size, label))))
  }
  grid(columns: (1fr, auto) * (seq.len() - 1) + (1fr,), align: horizon,
    column-gutter: 10pt, ..cells)
}

// Все полосы начинаются с нуля. Значения подписаны, длина задаётся одним масштабом.
#let bars(style, ..series, limit: 100, unit: [%]) = {
  assert(limit > 0 and series.pos().len() > 0, message: "Укажите положительный максимум и данные.")
  let cells = ()
  for (category, value) in series.pos() {
    assert(value >= 0 and value <= limit, message: "Значение вне шкалы графика.")
    cells.push(category)
    cells.push(block(width: 100%, fill: style.pale, height: 24pt, {
      if value > 0 { rect(width: 100% * value / limit, height: 24pt, fill: style.accent) }
    }))
    cells.push(str(value) + [~] + unit)
  }
  grid(columns: (auto, 1fr, auto), align: (left + horizon, left + horizon, right + horizon),
    row-gutter: 26pt, column-gutter: 16pt, ..cells)
}

#let code(style, body, color: true) = {
  // https://typst.app/docs/reference/text/raw/#parameters-theme
  set raw(theme: if color { style.syntax } else { none })
  block(width: 100%, fill: style.pale, inset: 18pt, body)
}
