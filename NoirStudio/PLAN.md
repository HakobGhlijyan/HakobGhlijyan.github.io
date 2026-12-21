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
Когда появится реальная ссылка (например, `https://apple.co/...` и Apple ID):
- [ ] **Верхний хедер (`NoirStudio/index.html`)**: заменить `href="#features"` на реальный URL App Store (`target="_blank" rel="noopener noreferrer"`), текст `Coming Soon` → `App Store`.
- [ ] **Карточка баннера `.live-card` (`NoirStudio/index.html`)**:
  - Заменить кнопку `Coming Soon` на официальный SVG-бейдж `assets/app-store-badge.svg` (`.live-badge`), ведущий на App Store.
  - Заменить заголовок `Coming Soon on the App Store` → `Now available on the App Store`.
- [ ] **Мобильное бургер-меню (`NoirStudio/index.html`)**: обновить `.mobile-nav-soon` на рабочую ссылку `Download on the App Store` (`data-i18n="getOnAppStore"`).
- [ ] **Нижний футер панели Features (`.panel-footer`)**: перевести кнопку с `#features` на реальную ссылку App Store с текстом `Download on the App Store`.
- [ ] **SEO / Smart App Banner (`NoirStudio/index.html`)**: добавить `<meta name="apple-itunes-app" content="app-id=<APPLE_ID>">` в `<head>`.
- [ ] **Конфиг (`NoirStudio/js/config.js`)**: прописать реальный `appStoreUrl`.
- [ ] **QR-код и иконки App Store (`NoirStudio/images/qr-code.png` или `assets/`)**:
  - Заменить `assets/qr-placeholder.svg` на настоящий QR-код приложения (`72×72px` в карточке, на мобильном `48×48px`).
  - Обернуть `<img>` QR-кода в кликабельную ссылку `<a href="<APP_STORE_URL>" target="_blank" rel="noopener noreferrer">` с hover-масштабированием.
  - При необходимости обновить/подставить финальные иконки приложения и кнопки App Store (`assets/app-store-badge.svg`, `assets/apple.logo@1x.png`).
- [ ] **Локализация (`NoirStudio/assets/main.js` и `NoirStudio/js/split-script.js`)**:
  - Во всех 6 языках (`en`, `ru`, `fr`, `de`, `es`, `it`) обновить ключи:
    - `comingSoon`: `'App Store'`
    - `getOnAppStore`: `'Download on the App Store'` / `'Скачать в App Store'` / и т.д.
    - `liveTitle`: `'Now available on the App Store'` / `'Уже доступно в App Store'` / и т.д.
- [ ] **Главное портфолио (`../index.html`)**:
  - В карточке `04: Noir Studio` заменить `<span class="app-store-soon">Coming soon</span>` на кликабельный `<a href="<APP_STORE_URL>" class="app-store-badge-link"><img src="resource/assets/images/app-store-badge.svg" ...></a>` (как у `CentSweep`, `Nightwell` и `Filter Studio`).
  - Обновить иконку/обложку и перевод подзаголовка в `resource/js/i18n.js` (что Noir Studio уже доступен в App Store).

### 2. Добавление демо-видео (`NoirStudio/demo_video/`)
- [ ] Добавить файлы видео (`iPhone_18_Pro_Max_0.mp4`, `iPhone_Duo_0.mp4`, `iPad_Pro_13_0.mp4`) в `NoirStudio/demo_video/`.
- [ ] Добавить вкладку/пункты видео в раздел `Screens` и соответствующие `<video>` слайды на правом холсте (по аналогии с `FilterStudio/`).
