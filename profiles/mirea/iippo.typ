// ИиППО, 09.03.04. МР «Выполнение и защита выпускной квалификационной
// работы», 2023, § 4.4, с. 34. https://online-edu.mirea.ru/mod/resource/view.php?id=605635
// Номер, точка, заголовок, состав титула и финальная фраза — из МР.
// Конкретные размеры, палитра и размещение символики — настройки этого профиля.
#import "../../core/lib.typ": deck, region
#import "academic.typ": academic, school, institution, authors

#let _letters = "АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ".clusters()
#let _index = counter("defense-slides-iippo")

#let iippo(
  student: none, group: none, supervisor: none, degree: none, rank: none, year: none,
  university: school.university, institute: school.institute, department: school.department,
  program: [09.03.04 Программная инженерия],
  track: [Разработка программных продуктов и проектирование информационных систем],
  city: school.city, emblem: none, theme: (:),
) = {
  for field in (university, institute, department, program, track, student, group, supervisor, city, year) {
    assert(field != none and field != [] and field != "", message: "Заполните реквизиты титульного слайда ИиППО.")
  }
  let style = academic + theme
  assert(style.title-size > style.body-size and style.cover-size > style.body-size,
    message: "Заголовок должен быть крупнее основного текста.")
  assert(style.accent != style.ink, message: "Выделите заголовок цветом.")
  let supervisor-line = (supervisor, degree, rank).filter(x => x != none).join([, ])
  let header(title, part: none, size: style.title-size) = {
    let title = if type(title) == str { text(title) } else { title }
    if title.func() == text {
      let plain = title.text.trim()
      assert(plain != "" and not plain.ends-with("."), message: "Уберите точку в конце заголовка.")
      assert(upper(plain.first()) == plain.first(), message: "Начните заголовок с прописной буквы.")
    }
    // Физическая страница и номер логического раздела различаются у 2.А. и 2.Б.
    if part == none or part == 0 { _index.step() }
    set par(leading: 0.32em)
    text(size: size, weight: "bold", fill: style.accent)[
      #context _index.display().#if part != none [#_letters.at(part).]~#title
    ]
  }
  let cover-layout(s, affiliation, title, details) = {
    institution(s, university, institute, department, emblem)
    region("тема работы", 45pt, 163pt, 870pt, 107pt, header(title, size: s.cover-size))
    region("направление и профиль", 45pt, 285pt, 870pt, 76pt, [
      #set par(leading: 0.42em)
      #text(size: s.detail-size)[*#program* \ #track]
    ])
    authors(s, group, student, supervisor-line, city, year, details)
  }
  let panel(s, title, source, body) = {
    let head = if type(title) == content and title.func() == metadata {
      header(title.value.title, part: title.value.part)
    } else { header(title) }
    region("заголовок", 42pt, 31pt, 876pt, 78pt, head)
    place(top + left, dx: 42pt, dy: 113pt, line(length: 876pt, stroke: 1.5pt + s.line))
    region("основной текст", 42pt, 140pt, 876pt, 336pt, body)
    if source != none {
      region("источник", 42pt, 494pt, 876pt, 40pt, text(size: 14pt, fill: s.muted, source))
    }
  }
  let base = deck(theme: style, cover-layout: cover-layout, slide-layout: panel)
  let (slide, ..) = base
  let sequence(title, ..parts, source: none) = {
    assert(parts.pos().len() >= 2 and parts.pos().len() <= _letters.len(), message: "Для продолжения нужны две или более части.")
    for (i, body) in parts.pos().enumerate() {
      slide(metadata((title: title, part: i)), body, source: source)
    }
  }
  let finish() = slide[Завершение доклада][
    #v(100pt)
    #align(center)[#text(size: 30pt, weight: "bold")[Спасибо за внимание. Доклад окончен.]]
  ]
  (..base, sequence: sequence, finish: finish)
}
