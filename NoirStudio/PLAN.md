# Noir Studio — План развития и релиза сайта

> Эталон структуры и процесса релиза: `FilterStudio/` (переход с `Coming Soon` на живую ссылку App Store по аналогии с коммитом `f7099c0`).

---

## Фаза 1 — Предрелизная версия сайта (Выполнено)

- [x] **Архитектура и структура 1-в-1 с `FilterStudio/`**:
  - `index.html`, `privacy/index.html`, `support/index.html`
  - `assets/` (`split-style.css`, `main.js`, `contact-form.js`, `app-store-badge.svg`, `apple.logo@1x.png`, `qr-placeholder.svg`, `achievements/`, `icons/`)
  - `css/` (`tokens.css`, `split-style.css`), `js/` (`config.js`, `contact-form.js`, `split-script.js`), `i18n/` (`en`, `ru`, `fr`, `de`, `es`, `it`), `demo_video/`
  - `PLAN.md`, `Journal.md`
- [x] **Визуальная система**: нейтрально-серая палитра (`#121316`, `#18191d`, `#222429`) и акцент `#BB5756` (Noir Crimson).
- [x] **Панели контента**:
  - **Features**: 7 шагов короткого тура (`Noir Onboarding 1..7.png`) + 12 достижений (`4` уровня в ряд в списке + `2×2` превью справа, все 48 PNG нормализованы к `1024×1024`).
  - **Screens**: 24 скриншота (`iPhone Duo`, `iPhone 18 Pro Max`, `iPad Pro`) с фильтрами по устройствам.
  - **Overview**: 18 шагов полного руководства (`Noir Guide 1..18.png`).
  - **About / Support / Privacy**: единый `cover.png` на правом холсте, форма Web3Forms (`dcb5a37e-085c-4e1c-8ebc-bd7e29968098`), 9 FAQ и 15 разделов Privacy Policy.
- [x] **Локализация**: 6 языков (`en`, `ru`, `fr`, `de`, `es`, `it`) на базе `Marketing/v_1.0.0/site/texts.json` и `ONBOARDING_TEXTS.md`.
- [x] **Портфолио (`../index.html`)**: добавлен как проект `04` (с обложкой `images/project-4.jpg`, иконкой `icon-1024.png`, статусом `Coming soon`), перечень в `Experience` расширен до 4 приложений, счётчик `Scaled Production Apps` обновлён на `4`. `Project-4` переименован в `Project-7`.

---

## Фаза 2 — Будущие задачи после релиза в App Store и добавления медиа

### 1. Подключение живой ссылки App Store (как в `FilterStudio/`)
- [x] **Верхний хедер (`NoirStudio/index.html`)**: ссылка обновлена на `https://apps.apple.com/app/id6825377142` (`target="_blank" rel="noopener noreferrer"`), текст `Coming Soon` → `App Store`.
- [x] **Карточка баннера `.live-card` (`NoirStudio/index.html`)**: кнопка `Coming Soon` заменена на официальный SVG-бейдж `assets/app-store-badge.svg` (`.live-badge`), заголовок обновлён на `Now available on the App Store`.
- [x] **Мобильное бургер-меню (`NoirStudio/index.html`)**: `.mobile-nav-soon` переведена на `https://apps.apple.com/app/id6825377142` (`Download on the App Store`).
- [x] **Нижний футер панели Features (`.panel-footer`)**: кнопка переведена на `https://apps.apple.com/app/id6825377142` (`Download on the App Store`).
- [x] **SEO / Smart App Banner (`NoirStudio/index.html`)**: добавлен `<meta name="apple-itunes-app" content="app-id=6825377142">` в `<head>`.
- [x] **Конфиг (`NoirStudio/js/config.js`)**: прописан `appStoreUrl: 'https://apps.apple.com/app/id6825377142'`.
- [x] **QR-код (`NoirStudio/images/qr-code.png`)**: `assets/qr-placeholder.svg` заменён на `images/qr-code.png` внутри кликабельной ссылки на App Store.
- [x] **Локализация (`NoirStudio/assets/main.js`)**: обновлены `comingSoon`, `getOnAppStore`, `liveTitle` во всех 6 языках (`en`, `ru`, `fr`, `de`, `es`, `it`).
- [x] **Главное портфолио (`../index.html`, `../resource/js/i18n.js`)**: в карточке `04: Noir Studio` бейдж `Coming soon` заменён на кликабельный `resource/assets/images/app-store-badge.svg` со ссылкой `https://apps.apple.com/app/id6825377142`.

### 2. Добавление демо-видео (`NoirStudio/demo_video/`)
- [ ] Добавить файлы видео (`iPhone_18_Pro_Max_0.mp4`, `iPhone_Duo_0.mp4`, `iPad_Pro_13_0.mp4`) в `NoirStudio/demo_video/`.
- [ ] Добавить вкладку/пункты видео в раздел `Screens` и соответствующие `<video>` слайды на правом холсте (по аналогии с `FilterStudio/`).
