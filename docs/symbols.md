# Герб и логотип РТУ МИРЭА

[Бренд-платформа](https://www.mirea.ru/mediapage/brend-platforma-rtu-mirea/) · [Брендбук 2026 года](https://mirea.ru/upload/medialibrary/54b/ktf1qtouqwre6610j0rx15x6p636fydb/Brandbook-RTU-MIREA.pdf) · [Оригиналы символики](https://www.mirea.ru/mediapage/the-symbolism-of-the-university/)

## Как выбрать знак

| Материал | Что ставить | Основание |
|---|---|---|
| Печатный титул и задание курсовой | Монохромный герб в составе бланка | [Порядок № 2691, приложения 1 и 2, с. 11–12](https://www.mirea.ru/upload/iblock/4b9/dxb09curz4it1i65s11il8c9p45ei0b3/Poryadok_organizacii_KP_pub.pdf#page=11) |
| Печатный титул ВКР бакалавра | Монохромный герб в составе бланка | [Положение о ВКР бакалавра, приложение 5, с. 25](https://www.mirea.ru/upload/iblock/07a/efq7ntewdjyg0c3uyw9wix443eg5vsx6/Polozhenie_o_VKR_bak_1.2.1_pub.pdf#page=25) |
| Защита курсовой | Следуйте требованиям дисциплины. Герб в примере слайдов повторяет оформление письменной работы по выбору автора. | [Порядок, пп. 2.5.1 и 4.6](https://www.mirea.ru/docs/713303/) |
| Защита ВКР бакалавра ИиППО | Заполните все реквизиты. Герб и его цвет в перечне для первого слайда не указаны. | [Методические рекомендации 09.03.04, 2023, § 4.4, с. 34](https://online-edu.mirea.ru/mod/resource/view.php?id=605635) |
| Фирменная презентация университета | Обязателен логотип на титульном слайде. Он уже есть в [макете Arial](mirea.md#branded). | [Брендбук, с. 147](https://mirea.ru/upload/medialibrary/54b/ktf1qtouqwre6610j0rx15x6p636fydb/Brandbook-RTU-MIREA.pdf#page=147) |

Сначала проверьте вид работы, год выпуска и утверждённый шаблон.
Бланк письменной работы определяет состав конкретной страницы.
Копировать его в презентацию целиком оснований нет.
Для самостоятельной презентации к защите в проверенных документах нет общего требования показывать герб в цвете или в чёрно-белом варианте.

Герб и логотип нельзя размещать на одном носителе, даже на разных страницах одной презентации.
[На с. 30](https://mirea.ru/upload/medialibrary/54b/ktf1qtouqwre6610j0rx15x6p636fydb/Brandbook-RTU-MIREA.pdf#page=30) приведены примеры мероприятий для каждого знака.
Особый случай — [мероприятия государственного уровня с официальными лицами, с. 13 и 18–20](https://mirea.ru/upload/medialibrary/54b/ktf1qtouqwre6610j0rx15x6p636fydb/Brandbook-RTU-MIREA.pdf#page=13).
Если организатор требует герб, запросите соответствующий макет без логотипа.

## Герб {#emblem}

Возьмите утверждённое изображение без перерисовки и перекраски.
Для [цветной печати](https://mirea.ru/upload/medialibrary/54b/ktf1qtouqwre6610j0rx15x6p636fydb/Brandbook-RTU-MIREA.pdf#page=12) предусмотрен полноцветный вариант на белом или корпоративном синем фоне.
Для [одноцветной печати](https://mirea.ru/upload/medialibrary/54b/ktf1qtouqwre6610j0rx15x6p636fydb/Brandbook-RTU-MIREA.pdf#page=14) рекомендован монохромный вариант.
[Упрощённые версии](https://mirea.ru/upload/medialibrary/54b/ktf1qtouqwre6610j0rx15x6p636fydb/Brandbook-RTU-MIREA.pdf#page=15) предназначены для малых и узких форматов.

С сайта университета можно скачать [чёрно-белый герб](https://www.mirea.ru/upload/medialibrary/93c/MIREA_Gerb_Black.jpg) и [цветной герб](https://www.mirea.ru/upload/medialibrary/c1a/MIREA_Gerb_Colour.jpg).
Оба файла JPEG имеют белый фон.
Используйте их на белой подложке.
В своём проекте сохраните выбранный файл рядом с исходниками, например в каталоге `assets`.

```typ
#let mark = image("assets/MIREA_Gerb_Black.jpg", width: 61pt)
#let profile = mirea.coursework(..records, emblem: mark)
```

Словарь `records` возьмите из [примера курсовой](mirea.md#coursework).
Для [ВКР](mirea.md#iippo) передайте тот же аргумент `emblem` в `mirea.iippo`.
Без него реквизиты встанут у левого поля.

Вокруг герба с каждой стороны оставьте свободное пространство шириной не менее 2/5 ширины герба.
Внутри этого поля не размещайте текст, разделители и переходы фона ([с. 17](https://mirea.ru/upload/medialibrary/54b/ktf1qtouqwre6610j0rx15x6p636fydb/Brandbook-RTU-MIREA.pdf#page=17)).
При ширине 61 пт расчётное поле равно 24,4 пт.
[Макет обложки](https://github.com/Kirill555dg/typst-defense-slides/blob/main/profiles/mirea/academic.typ) оставляет до текста 28 пт и выравнивает центр герба по середине всего блока реквизитов с учётом переносов.
Размеры 61 и 28 пт выбраны для этого макета.

## Логотип {#logo}

| Фон | Исполнение логотипа |
|---|---|
| Однородный белый | Цветное |
| Корпоративный синий | Белое |
| Корпоративный бирюзово-синий | Синее |
| Чёрно-белая печать на белом или сером | Чёрное |
| Чёрно-белая печать на чёрном | Белое |

[Страницы 23–26](https://mirea.ru/upload/medialibrary/54b/ktf1qtouqwre6610j0rx15x6p636fydb/Brandbook-RTU-MIREA.pdf#page=23) дают варианты для русского и английского написания.
Для чёрно-белой печати используйте готовый монохромный вариант.
Сохраните пропорции, цвет и расположение частей оригинала ([с. 27–29](https://mirea.ru/upload/medialibrary/54b/ktf1qtouqwre6610j0rx15x6p636fydb/Brandbook-RTU-MIREA.pdf#page=27)).

Оставьте вокруг логотипа свободное поле, равное высоте букв «РТУ МИРЭА» в знаке ([с. 62–63](https://mirea.ru/upload/medialibrary/54b/ktf1qtouqwre6610j0rx15x6p636fydb/Brandbook-RTU-MIREA.pdf#page=62)).
Для института считайте от границ всей композиции.
Если предусмотрено соседство с партнёрскими логотипами, сверьтесь с [правилами совместного размещения](https://mirea.ru/upload/medialibrary/54b/ktf1qtouqwre6610j0rx15x6p636fydb/Brandbook-RTU-MIREA.pdf#page=64).

Для ИИТ используйте [готовую композицию](https://www.mirea.ru/upload/medialibrary/681/d2x2unpnfscgtfjdhbqrzes6xkuvfzw7/IIT.zip) в цвете на белом фоне или в белом исполнении на фирменном фоне института ([с. 36](https://mirea.ru/upload/medialibrary/54b/ktf1qtouqwre6610j0rx15x6p636fydb/Brandbook-RTU-MIREA.pdf#page=36)).
Название кафедры указывайте в реквизитах отдельно от логотипа.
Добавлять кафедру к самому знаку нельзя ([с. 34](https://mirea.ru/upload/medialibrary/54b/ktf1qtouqwre6610j0rx15x6p636fydb/Brandbook-RTU-MIREA.pdf#page=34)).

## Палитра и шрифт фирменных слайдов

На внешних мероприятиях используйте [палитру университета, с. 73](https://mirea.ru/upload/medialibrary/54b/ktf1qtouqwre6610j0rx15x6p636fydb/Brandbook-RTU-MIREA.pdf#page=73).
Основные цвета — синий `#355CA8` и бирюзово-синий `#5FC1CF`, дополнительные — `#A7D9DE` и `#E6E6E6`.
Для внутренних мероприятий и работы со студентами и абитуриентами допустима также [палитра института, с. 74](https://mirea.ru/upload/medialibrary/54b/ktf1qtouqwre6610j0rx15x6p636fydb/Brandbook-RTU-MIREA.pdf#page=74).
Цвета ИИТ — `#706F6F`, `#3C3C3B`, `#BDBCBC` и `#E6E6E6`.

Для фирменных презентаций [с. 147](https://mirea.ru/upload/medialibrary/54b/ktf1qtouqwre6610j0rx15x6p636fydb/Brandbook-RTU-MIREA.pdf#page=147) задаёт формат 16:9, зоны макета, шрифт [DIN Pro](https://www.mirea.ru/upload/medialibrary/e79/x8xi8nboqjr7etxrbtd95dr4hd5c1r53/SHablon-dlya-prezentatsii-RTU-MIREA_Osnovnoy-shrift.rar) и допустимый при его отсутствии [Arial](https://www.mirea.ru/upload/medialibrary/9f8/lude0no8k0l3sbm9y5vicpkao57fsayf/SHablon-dlya-prezentatsii-RTU-MIREA_Arial.rar).
Сохраните параметры текста из выданной версии.
Используйте готовую [графику, с. 91–95](https://mirea.ru/upload/medialibrary/54b/ktf1qtouqwre6610j0rx15x6p636fydb/Brandbook-RTU-MIREA.pdf#page=91), [пиктограммы и фотостиль, с. 108–111](https://mirea.ru/upload/medialibrary/54b/ktf1qtouqwre6610j0rx15x6p636fydb/Brandbook-RTU-MIREA.pdf#page=108).
Параметры фирменных слайдов не меняют оформление печатной записки.
