// Это параметры демонстрационного слайда. Состав реквизитов уточняет кафедра.
// Актуальное положение о ВКР бакалавра — https://www.mirea.ru/docs/177322/
#import "../../core/lib.typ": deck, neutral
#import "brand.typ": branded

#let defense(
  institution: [РТУ МИРЭА], institute: none, department: none, theme: neutral,
) = {
  let records = (institution, institute, department).filter(x => x != none)
  deck(theme: theme, affiliation: records.join(linebreak()))
}
#import "iippo.typ": iippo
#import "coursework.typ": coursework
