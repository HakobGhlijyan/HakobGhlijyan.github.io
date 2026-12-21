# Onboarding screenshots / Скриншоты онбординга

> Module N-23.1. Texts of every page (6 languages): `ONBOARDING_TEXTS.md`. / Тексты каждой страницы (6 языков): `ONBOARDING_TEXTS.md`.

## 1. Naming — exactly / Именование — строго

| Set / Набор | Asset name / Имя ассета | Pages / Страницы |
|---|---|---|
| Welcome tour (short, first launch) / Короткий тур | `Noir Onboarding 1` … `Noir Onboarding 7` | 7 |
| Full guide (Settings ▸ Help ▸ Full Guide) / Полное руководство | `Noir Guide 1` … `Noir Guide 18` | 18 |

- **EN:** the name is *words with a space, then the number* — **a space, not an underscore**, capital `N`, no leading zero (`Noir Guide 7`, not `Noir_Guide_07`). The number is the page number in the tables below. The code builds the name as `"<prefix> <number>"` (`NoirOnboardingPage.screenshotName(for:kind:)`).
- **RU:** имя — *слова через пробел, затем номер*: **пробел, а не подчёркивание**, заглавная `N`, без нуля впереди (`Noir Guide 7`, а не `Noir_Guide_07`). Номер — номер страницы из таблиц ниже. Код собирает имя как `"<префикс> <номер>"` (`NoirOnboardingPage.screenshotName(for:kind:)`).

## 2. How to add / Как добавить

1. **EN:** In Xcode open `Resources/Assets.xcassets`, drag the PNG in — Xcode creates an Image Set named after the file; make sure the name is exactly as above (rename the set if needed). Keep **Appearances: None** (one image for light and dark). **RU:** В Xcode откройте `Resources/Assets.xcassets`, перетащите PNG — Xcode создаст Image Set с именем файла; имя должно быть ровно как выше (при необходимости переименуйте набор). Оставьте **Appearances: None** (одна картинка для светлой и тёмной).
2. **EN:** Put them in a group (e.g. `Onboarding`) — but **do not** turn on *Provides Namespace* for the group, otherwise the name changes. **RU:** Можно положить в группу (например, `Onboarding`), но **не** включайте *Provides Namespace* — иначе имя изменится.
3. **EN:** Format PNG (or HEIC), 1× universal slot is enough. **RU:** Формат PNG (или HEIC), достаточно одного universal-слота.

## 3. Size and look — the same for all / Размер и вид — одинаковые для всех

- **EN:** Real full-screen screenshots of the app from **one device and one orientation** (portrait), e.g. iPhone 17/18 Pro in the Simulator (⌘S saves a screenshot). **All images must have the same pixel size**: the carousel draws the phone frame from the size of the first image and scales every page to it. Use one appearance (light **or** dark) for the whole set, status bar 9:41 (Simulator ▸ Features ▸ Status Bar, or Xcode's *Override status bar*), no notifications, full battery.
- **RU:** Настоящие полноэкранные скриншоты приложения с **одного устройства и в одной ориентации** (портрет), например iPhone 17/18 Pro в симуляторе (⌘S сохраняет скриншот). **Все изображения — одного размера в пикселях**: карусель рисует рамку телефона по размеру первого изображения и подгоняет под него все страницы. Одна тема на весь набор (светлая **или** тёмная), строка статуса 9:41, без уведомлений, полная батарея.
- **EN:** Use a clean demo library (a few good photos, the Pro account or the Debug seeder) so the screens look attractive. **RU:** Используйте чистую демо-библиотеку (несколько красивых фото, Pro-аккаунт или Debug-сидер), чтобы экраны выглядели красиво.

## 4. Short tour — what to capture / Короткий тур — что снимать

| # | Asset | Page title | Capture / Что снять |
|---|---|---|---|
| 1 | `Noir Onboarding 1` | Shoot with a swipe | Editor tab (Intro) with «Open Editor» and the camera button / вкладка Editor: «Open Editor» и кнопка камеры |
| 2 | `Noir Onboarding 2` | Everything for your photo | Editor with a photo and the tools row (filters, crop, light, watermark) / редактор с фото и панелью инструментов |
| 3 | `Noir Onboarding 3` | Your photo library | Photos tab: grid with several photos / вкладка Photos: сетка с фото |
| 4 | `Noir Onboarding 4` | Profile and achievements | Profile tab: header + achievements grid with a few earned badges / Профиль: шапка + сетка достижений с несколькими полученными |
| 5 | `Noir Onboarding 5` | Keep it in iCloud | Settings ▸ Storage with iCloud selected / Настройки ▸ Хранилище, выбран iCloud |
| 6 | `Noir Onboarding 6` | Free and Pro | Paywall (plans + packs) / экран подписки (планы + паки) |
| 7 | `Noir Onboarding 7` | Settings and shortcuts | Settings top: theme, accent, app icon; or Home Screen with Noir widgets / верх Настроек: тема, акцент, иконка; или экран «Домой» с виджетами Noir |

## 5. Full guide — what to capture / Полное руководство — что снимать

| # | Asset | Page title | Capture / Что снять |
|---|---|---|---|
| 1 | `Noir Guide 1` | Shoot with a swipe | Camera screen (viewfinder) / экран камеры |
| 2 | `Noir Guide 2` | Pick any photo | Photo picker with the library / выбор фото из библиотеки |
| 3 | `Noir Guide 3` | Filters in one swipe | Editor ▸ Filters tab, a filter applied / редактор ▸ Фильтры, фильтр применён |
| 4 | `Noir Guide 4` | Crop and flip | Editor ▸ Crop tab with the aspect-ratio dial / редактор ▸ Кадрирование с циферблатом |
| 5 | `Noir Guide 5` | Fine-tune the light | Editor ▸ Adjustments sliders / редактор ▸ ползунки яркости, контраста, насыщенности |
| 6 | `Noir Guide 6` | Add a watermark | Editor ▸ Watermark tab with a stamp visible / редактор ▸ Водяной знак, штамп виден |
| 7 | `Noir Guide 7` | Save in your quality | Settings ▸ Export quality (or the Save preview sheet) / Настройки ▸ Качество экспорта (или лист предпросмотра сохранения) |
| 8 | `Noir Guide 8` | Your library | Photos tab, a photo's search/filter bar or versions / вкладка Photos: поиск/фильтры или версии |
| 9 | `Noir Guide 9` | Collections and insights | Collections tab: albums, trends, heatmap / вкладка Collections: альбомы, тренды, активность |
| 10 | `Noir Guide 10` | Your profile | Profile header: name, nickname, photo / шапка Профиля: имя, ник, фото |
| 11 | `Noir Guide 11` | Collect achievements | Achievement detail sheet (a gold badge) / лист достижения (золотой значок) |
| 12 | `Noir Guide 12` | Keep it in iCloud | Settings ▸ Storage (iCloud) / Настройки ▸ Хранилище (iCloud) |
| 13 | `Noir Guide 13` | Free and Pro | Paywall / экран подписки |
| 14 | `Noir Guide 14` | Restore and promo codes | Settings ▸ Purchases (Restore, Redeem code, Manage) / Настройки ▸ Покупки |
| 15 | `Noir Guide 15` | Make it yours | Settings ▸ theme, accent, or the app-icon picker / Настройки ▸ тема, акцент или выбор иконки |
| 16 | `Noir Guide 16` | Widgets | Home Screen with Noir widgets / экран «Домой» с виджетами Noir |
| 17 | `Noir Guide 17` | Control Center | Control Center with the Camera and Editor controls / Пункт управления с кнопками «Камера» и «Редактор» |
| 18 | `Noir Guide 18` | Private by design | Settings ▸ Permissions section / Настройки ▸ раздел разрешений |

## 6. Until real screenshots exist (demo frames `scr1…scr6`) / Пока нет своих (демо-кадры)

- **EN:** A page without its own screenshot shows a demo frame from the assets: `scr1`, `scr2`, … `scr6` (in rotation by page position). If some demo frames are deleted, the first remaining one is used — **even a single `scr1` is enough** to test the whole tour and guide. The text of every page is always shown.
- **RU:** Страница без своего скриншота показывает демо-кадр из ассетов: `scr1`, `scr2`, … `scr6` (по кругу по позиции страницы). Если часть демо-кадров удалена, берётся первый оставшийся — **хватит даже одного `scr1`**, чтобы проверить весь тур и руководство. Текст каждой страницы показывается всегда.
- **EN:** Replace gradually: add `Noir Onboarding 1` and that page instantly uses it; the rest keep the demo frame. When all 25 exist, delete `scr1…scr6`. **RU:** Заменяйте постепенно: добавили `Noir Onboarding 1` — эта страница сразу берёт его, остальные остаются на демо-кадре. Когда готовы все 25 — удалите `scr1…scr6`.

## 7. Zoom anchors: where they live and how to change them / Якоря приближения: где лежат и как менять

- **EN:** Each page zooms into its screenshot while the page is shown (the iPhone frame scales up around an anchor point, so the interesting part of the picture stays on screen). The zoom factor and the anchor are set **per page** in `NoirStudioApp/Core/Views/OnBoarding/Model/NoirOnboardingPage.swift`: the lists `short` (7 pages) and `long` (18 pages) — every line is `Row(title, text, zoom, anchor)`. The anchor values are defined right below, in the `// MARK: Zoom Anchors` block: `aboveTop`, `top`, `bottom` (a `UnitPoint`: x 0…1 from left to right, y 0…1 from top to bottom). The carousel applies them in `View/iOS26StyleOnBoarding.swift` (`scaleEffect(zoomScale, anchor: zoomAnchor)`).
- **RU:** Каждая страница приближает свой скриншот, пока показана (рамка iPhone увеличивается вокруг точки-якоря, поэтому нужная часть картинки остаётся на экране). Коэффициент и якорь заданы **для каждой страницы** в `NoirStudioApp/Core/Views/OnBoarding/Model/NoirOnboardingPage.swift`: списки `short` (7 страниц) и `long` (18 страниц) — каждая строка это `Row(заголовок, текст, zoom, якорь)`. Значения якорей определены ниже, в блоке `// MARK: Zoom Anchors`: `aboveTop`, `top`, `bottom` (`UnitPoint`: x 0…1 слева направо, y 0…1 сверху вниз). Применяются в `View/iOS26StyleOnBoarding.swift` (`scaleEffect(zoomScale, anchor: zoomAnchor)`).
- **How to aim / Как целиться:** `bottom` = zoom to the lower part of the screenshot (tab bar, buttons); `top` = the upper part (title, header); `aboveTop` = a little above the top edge (the frame moves down, the top stays visible). To aim at the middle use `UnitPoint(x: 0.5, y: 0.5)`; to the left/right change x. A larger zoom (1.3 vs 1.2) zooms in more. / `bottom` — приблизить нижнюю часть (таб-бар, кнопки); `top` — верхнюю (заголовок, шапка); `aboveTop` — чуть выше верхнего края. Для середины — `UnitPoint(x: 0.5, y: 0.5)`; левее/правее — меняйте x. Больше zoom (1.3 вместо 1.2) — сильнее приближение.
- **Tip / Совет:** the anchors currently match the *suggested* screenshots (tables in §4 and §5). After you make the real screenshots, adjust per page; the tests only check page counts and names, not anchors. / Сейчас якоря подобраны под *предложенные* скриншоты (таблицы в §4 и §5). Когда сделаете настоящие — подстройте по страницам; тесты проверяют только число страниц и имена, не якоря.

### Short tour / Короткий тур — `Noir Onboarding N`

| # | Title key / Ключ заголовка | Zoom | Anchor / Якорь |
|---|---|---|---|
| 1 | `page1` | 1.3 | aboveTop (x 0.5, y −0.2) |
| 2 | `tourS2` | 1.3 | bottom (x 0.5, y 1.0) |
| 3 | `tourS3` | 1.3 | top (x 0.5, y 0.0) |
| 4 | `tourS4` | 1.2 | top (x 0.5, y 0.0) |
| 5 | `tourIcloud` | 1.2 | bottom (x 0.5, y 1.0) |
| 6 | `tourPro` | 1.2 | bottom (x 0.5, y 1.0) |
| 7 | `tourS7` | 1.3 | top (x 0.5, y 0.0) |

### Full guide / Полный гайд — `Noir Guide N`

| # | Title key / Ключ заголовка | Zoom | Anchor / Якорь |
|---|---|---|---|
| 1 | `page1` | 1.3 | aboveTop (x 0.5, y −0.2) |
| 2 | `page2` | 1.3 | bottom (x 0.5, y 1.0) |
| 3 | `page3` | 1.3 | aboveTop (x 0.5, y −0.2) |
| 4 | `page4` | 1.2 | bottom (x 0.5, y 1.0) |
| 5 | `page5` | 1.2 | bottom (x 0.5, y 1.0) |
| 6 | `page6` | 1.2 | bottom (x 0.5, y 1.0) |
| 7 | `tourSave` | 1.2 | bottom (x 0.5, y 1.0) |
| 8 | `page7` | 1.3 | top (x 0.5, y 0.0) |
| 9 | `page8` | 1.3 | top (x 0.5, y 0.0) |
| 10 | `tourProfile` | 1.2 | top (x 0.5, y 0.0) |
| 11 | `tourAchievements` | 1.2 | top (x 0.5, y 0.0) |
| 12 | `tourIcloud` | 1.2 | bottom (x 0.5, y 1.0) |
| 13 | `tourPro` | 1.2 | bottom (x 0.5, y 1.0) |
| 14 | `tourRestore` | 1.2 | bottom (x 0.5, y 1.0) |
| 15 | `tourLooks` | 1.2 | bottom (x 0.5, y 1.0) |
| 16 | `tourWidgets` | 1.3 | top (x 0.5, y 0.0) |
| 17 | `tourControl` | 1.3 | top (x 0.5, y 0.0) |
| 18 | `tourPrivacy` | 1.2 | bottom (x 0.5, y 1.0) |

## 8. Checklist / Чек-лист

- [ ] 7 + 18 images, names exactly as above / 7 + 18 картинок, имена ровно как выше
- [ ] same pixel size, portrait, one appearance / один размер в пикселях, портрет, одна тема
- [ ] Appearances: None, no namespace on the group / Appearances: None, у группы нет namespace
- [ ] Clean install → short tour → permission screen; Settings ▸ Help ▸ Full Guide → 18 pages / чистая установка → тур → экран разрешений; Настройки ▸ Help ▸ Full Guide → 18 страниц
