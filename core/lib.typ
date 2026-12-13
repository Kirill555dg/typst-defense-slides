#import "@preview/touying:0.7.3": config-page, config-common, touying-slides, themes
#import "layout.typ": width, height, neutral, neutral-cover, neutral-page, region
#import "figures.typ": columns, metric, chain, bars, code

// Замыкание хранит параметры конкретной презентации. Конфигурация темы
// не меняет чужую презентацию при импорте и не требует глобального состояния.
#let deck(theme: neutral, affiliation: [], cover-layout: neutral-cover, slide-layout: neutral-page) = {
  let setup(body) = {
    set text(font: theme.font, lang: "ru", fill: theme.ink,
      size: theme.body-size, hyphenate: false, overhang: false)
    set par(leading: 0.50em, justify: false)
    show raw: set text(size: theme.detail-size)
    show: touying-slides.with(
      config-page(width: width, height: height, margin: 0pt, fill: white),
      config-common(slide-fn: themes.default.slide, show-strong-with-alert: false),
    )
    body
  }
  let cover(title, details) = themes.default.slide[
    #cover-layout(theme, affiliation, title, details)
  ]
  let slide(title, body, source: none) = themes.default.slide[
    #slide-layout(theme, title, source, body)
  ]
  (
    setup: setup, theme: theme, cover: cover, slide: slide,
    columns: columns, metric: metric.with(theme), chain: chain.with(theme),
    bars: bars.with(theme), code: code.with(theme),
  )
}
