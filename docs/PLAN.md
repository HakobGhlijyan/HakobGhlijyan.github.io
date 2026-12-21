# Portfolio & Ecosystem — Master Plan (`hakobghlijyan.github.io`)

## 1. Структура корня репозитория
- `index.html` — главная страница портфолио (6 языков: `en`, `ru`, `fr`, `de`, `es`, `it`; тёмная и светлая темы; адаптивный бургер с `1080px`).
- `resource/` — все ресурсы главного портфолио (`assets/`, `css/`, `js/`, `images/`).
- `docs/` — документация проекта (`PLAN.md`, `HANDOFF.md`, `Journal.md`, `TEMPLATE.md`).
- **Рабочие сайты приложений**:
  - `CentSweep/` — App Store live (`id6817294857`)
  - `Nightwell/` — App Store live (`id6823939137`)
  - `FilterStudio/` — App Store live (`https://apple.co/4zl4g0K`, `id6825377434`)
  - `NoirStudio/` — предрелиз (`Coming Soon`, план запуска в `NoirStudio/PLAN.md`)
- **Шаблоны и референсы**:
  - `Project-Template/`, `Project-5/`, `Project-6/`
  - `Reference Examples Site/`

---

## 2. Текущие задачи
- [x] Перенести ресурсы портфолио (`assets/`, `css/`, `js/`, `images/`) в `resource/`.
- [x] Перенести все корневые `.md` файлы (`HANDOFF.md`, `Journal.md`, `TEMPLATE.md`) в `docs/` и завести `docs/PLAN.md`.
- [x] Удалить неиспользуемые скриншоты, дубликаты и старые заглушки по сайтам.
- [x] Зафиксировать удаление `Project-7/`.
- [x] Подготовить креативы App Store Connect в `resource/banner/*/v4/` (в разработке / для App Store Connect: `5244×2950`, `3840×1646`, `3840×2560`, `1920×1280`, opaque PNG без альфы, строго в `ART SAFE AREA`); старые `v1`–`v3` удалены.

## 3. Следующие вехи и дорожная карта приложений
- [ ] **Интеграция баннеров `v4/` (`resource/banner/*/v4/`) на сайты (в разработке, по будущему запросу)**:
  - Сейчас `v4/` используется в **App Store Connect**; позже при необходимости подключить их в промо-блоки / `og:image` / обложки соответствующих сайтов.
- [ ] **Релиз `NoirStudio/` в App Store**:
  - Выполнить Фазу 2 по чеклисту в `NoirStudio/PLAN.md`: подставить реальную ссылку App Store, живые бейджи и иконки App Store, кликабельный QR-код, `demo_video/`, обновить карточку `04: Noir Studio` в корневом `index.html` (`resource/assets/images/app-store-badge.svg`) и тексты в `resource/js/i18n.js`.
- [ ] **Приложение №5 — `Music Player`** (сейчас слот `Project-5/`):
  - Развернуть полноценный сайт в `MusicPlayer/` (или на базе `Project-5/` / `Project-Template/`) по единой split-screen архитектуре `FilterStudio/` / `Nightwell/` / `NoirStudio/`: разделы `Features`, `Screens`, `Overview`, `About`, `Support` (Web3Forms), `Privacy`, отдельные `privacy/` и `support/`, 6 языков (`en`, `ru`, `fr`, `de`, `es`, `it`), индивидуальная палитра, иконка, обложка и карточка №05 в портфолио.
- [ ] **Приложение №6 — `QR Ultra Scanner`** (сейчас слот `Project-6/`):
  - Развернуть полноценный сайт в `QRUltraScanner/` (или на базе `Project-6/` / `Project-Template/`) по той же единой split-screen архитектуре (`Features`, `Screens`, `Overview`, `About`, `Support`, `Privacy`, 6 языков, отдельные `privacy/` и `support/`) и обновить карточку №06 в портфолио.
  - После выхода `Music Player` и `QR Ultra Scanner` обновить счётчик `Scaled Production Apps` (`4` → `5` → `6`).
