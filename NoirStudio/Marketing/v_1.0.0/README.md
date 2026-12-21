# Release 1.0.0 — Noir Studio

> Всё для первого релиза в одной папке: тексты стора, заметки ревьюеру, покупки, сайт, медиа, порядок действий. / Everything for the first release in one folder.
> Модуль N-25. Генерируемые файлы (`AppStore-Listing.md`, `StoreKit-ASC.md`, `Website-Texts.md`, `site/texts.json`) собираются из `Tools/release_data/*` командой `python3 Tools/build_release_docs.py` — **правьте данные в `Tools/release_data/`, не сами `.md`**; скрипт проверяет лимиты App Store Connect.

| Файл | Что внутри | Когда нужен |
|---|---|---|
| `ASC-Steps.md` | порядок: запись приложения → App Privacy → цены → покупки → версия → сборка → TestFlight → ревью; чек-лист TestFlight из 20 пунктов | вести как план |
| `AppStore-Listing.md` | Name, Subtitle, Promo, Keywords, Description × 6 языков + все не локализуемые поля | страница версии |
| `StoreKit-ASC.md` | 6 продуктов: ID, цены, триал 7 дней, уровни, локализации × 6 (с лимитами), скриншот и заметки для каждого, как создать, `.storekit`, ASC | Monetization |
| `Review-Notes.md` | текст для App Review Information + ответ в Resolution Center | перед отправкой |
| `Website-Texts.md`, `site/texts.json` | тексты сайта × 6 языков: hero, Features, Screens, Philosophy, About, FAQ, Privacy | сайт |
| `AI-Site-Prompt.md` | подробный промпт для AI: сайт-близнец Filter Studio (Features = мини-гайд 7, Overview = полный гайд 18) | вёрстка сайта |
| `Media-Checklist.md` | какие скриншоты, видео, PNG снять, размеры, имена файлов | съёмка |

## Обновление для новой версии / Next versions
Создать `Release/1.1.0/` (копия структуры): новые тексты «What's New» — `whatsnew` в `Tools/release_data/listing_data.py`, `MARKETING_VERSION` и build. Для обновлений Review-Notes и StoreKit обычно не меняются.

## Известные решения владельца / Owner decisions
- **Сайт:** `https://hakobghlijyan.github.io/NoirStudio/` (по образцу `…/FilterStudio/`); Privacy = `#privacy`, Support = `#support`.
- **Overview** = полный гайд (18), **Features** = короткий тур (7) + 10 карточек, **About** включает камеру, iCloud, профиль и достижения; про платность — как есть: бесплатно + Pro, цен нет.
- **App Lock** (N-26) войдёт в 1.0.0: после N-26 добавить строку в раздел MAKE IT YOURS листинга (6 языков), в FAQ и About сайта, в `Docs/`.
- Продукты: Monthly 1.99, Yearly 19.99, Lifetime 39.99, паки 0.99 / 1.99 / 2.99 (25 / 50 / 100 использований).
