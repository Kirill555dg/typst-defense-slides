// РТУ МИРЭА, приказ от 05.10.2026 № 2691, пп. 2.5.1 и 4.6.
// https://www.mirea.ru/docs/713303/
// Приложение 1 относится к письменной работе. Обложка доклада — авторский
// макет, герб подключается только при передаче изображения в параметр emblem.
#import "../../core/lib.typ": deck, region
#import "../../core/layout.typ": neutral-page
#import "academic.typ": academic, school, institution, authors

#let coursework(
  subject: none, student: none, group: none, supervisor: none, year: none,
  university: school.university, institute: school.institute, department: school.department,
  city: school.city, kind: [Курсовая работа], emblem: none, theme: (:),
) = {
  for field in (university, institute, department, kind, subject, student, group, supervisor, city, year) {
    assert(field != none and field != [] and field != "", message: "Заполните реквизиты курсовой работы.")
  }
  let cover-layout(s, affiliation, title, details) = {
    institution(s, university, institute, department, emblem)
    region("дисциплина", 45pt, 166pt, 870pt, 58pt,
      text(size: s.detail-size, fill: s.muted)[#kind по дисциплине «#subject»])
    region("тема курсовой", 45pt, 232pt, 870pt, 128pt, [
      #set par(leading: 0.3em)
      #text(size: s.cover-size, weight: "bold", fill: s.accent, title)
    ])
    authors(s, group, student, supervisor, city, year, details)
  }
  // Номер внизу рабочего слайда. Буквенной схемы и финальной фразы ВКР здесь нет.
  let panel(s, title, source, body) = neutral-page((..s, ink: s.accent), title, source, body)
  deck(theme: (..academic, cover-size: 34pt, ..theme),
    cover-layout: cover-layout, slide-layout: panel)
}
