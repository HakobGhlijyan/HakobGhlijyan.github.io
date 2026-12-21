# Media-Checklist — скриншоты и видео / Screenshots and videos (Noir Studio 1.0.0)

> Что снять один раз и где использовать: App Store, сайт, онбординг. Названия файлов онбординга — по `Docs/ONBOARDING_SCREENSHOTS.md` (`Noir Onboarding 1…7`, `Noir Guide 1…18`, с пробелом).

## 1. Правила съёмки
- Симулятор: iPhone 17 Pro Max (6.9"), iPad Pro 13" (M5). Чистая установка, язык English; для других языков — повторить набор (или только 3 главных кадра).
- Тёмная тема для основной серии (Noir лучше выглядит), один кадр в светлой. Фото — ваши демо-снимки (Original → Noir → Mono для контраста).
- Без отладочных панелей (Debug-секции Settings скрыты в Release). Время 9:41, полная батарея (Simulator ▸ Features ▸ Status Bar / `xcrun simctl status_bar booted override --time 9:41 --batteryLevel 100`).
- PNG, без прозрачности. Размеры App Store: iPhone 6.9" — 1320×2868; iPad 13" — 2064×2752.

## 2. App Store — 6–8 кадров на устройство (порядок = порядок продажи)
| # | Кадр | Подпись (заголовок на кадре) |
|---|---|---|
| 1 | Редактор, фото в фильтре Noir | Calm black-and-white studio |
| 2 | Камера (свайп с вкладки «Редактор») | Shoot with a swipe |
| 3 | Карусель фильтров с live-превью | Filters with live preview |
| 4 | Обрезка с диском | Crop, rotate, mirror |
| 5 | Свет + водяной знак | Light, colour & your signature |
| 6 | Photos: сетка + версии | Every edit is a version |
| 7 | Collections: статистика | See your library grow |
| 8 | Профиль: достижения | Collect 12 achievements |
(Paywall и iCloud в скриншоты стора не берём — только в ASC-скриншоты покупок.)
Подписи на 6 языков — по `Website-Texts.md` (Features) или короче по смыслу.

## 3. Покупки — скриншоты для ревью (6 штук)
См. `StoreKit-ASC.md`, §3: Monthly, Yearly, Lifetime, Pack Small / Medium / Large.

## 4. Сайт (по образцу Filter Studio)
Положить в `NoirStudio/assets/` (имена — для AI-промпта):
| Раздел | Файлы | Что |
|---|---|---|
| Cover | `cover.png` | главный кадр hero (iPhone + iPad вместе) |
| Duo | `duo-1…4.png` | iPhone Duo / складной формат, по желанию |
| iPhone | `iphone-01…10.png` | те же 8 кадров + paywall + Settings |
| iPad | `ipad-01…10.png` | то же на iPad |
| Videos | `video-editor.mp4`, `video-camera.mp4`, `video-library.mp4` (H.264, ≤20 МБ, 1080 p) + постер `.jpg` | запись экрана: редактор (фильтр → crop → watermark → save), камера, Photos/Collections |
| Overview | `overview/NN.png` (18) | кадры полного гайда — те же, что `Noir Guide 1…18` |
| Features | `features/NN.png` (7) | кадры короткого тура — `Noir Onboarding 1…7` |
| Achievements | `achievements/*.png` | ваши PNG значков (12 × 4 уровня) |
| Иконки | `icon-1024.png`, `favicon.png`, `apple-touch-icon.png`, `og-image.png` (1200×630) | |
| App Store badge | официальный SVG бейджа (из Apple Marketing Tools) | ссылка — после появления App Store ID |

## 5. Видео для App Store (App Preview, по желанию)
15–30 с, 886×1920 (iPhone 6.9"), только запись экрана симулятора/устройства: камера → фильтры → crop → save → Photos. Без музыки с авторскими правами.

## 6. Статус / Status
- [ ] iPhone 6.9" (8) · [ ] iPad 13" (8) · [ ] 6 скриншотов покупок · [ ] Сайт: cover, iphone, ipad, videos · [ ] Overview 18 · [ ] Features 7 · [ ] Achievements · [ ] Иконки/og-image
