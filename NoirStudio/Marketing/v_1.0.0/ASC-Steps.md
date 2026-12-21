# ASC-Steps — от нуля до отправки на ревью / From zero to review submission (Noir Studio 1.0.0)

> Порядок работы владельца в App Store Connect (ASC), Xcode и TestFlight. Тексты — `AppStore-Listing.md`, покупки — `StoreKit-ASC.md`, заметки ревьюеру — `Review-Notes.md`. Всё, что делает владелец руками, помечено ⬜.

## 0. Перед ASC (в проекте / in the project)
- [x] Bundle ID приложения `com.hakobghlijyan.NoirStudioApp`; виджеты `com.hakobghlijyan.NoirStudioApp.NoirStudioWidgets`; App Group и iCloud-контейнер `iCloud.com.hakobghlijyan.NoirStudioApp` — те же, что в Capabilities.
- [x] `MARKETING_VERSION = 1.0.0`, `CURRENT_PROJECT_VERSION = 1`; `ITSAppUsesNonExemptEncryption = NO`.
- [x] `PrivacyInfo.xcprivacy` у приложения и виджета (N-24.2).
- [x] Usage descriptions: камера, «Фото» (чтение и добавление) — `InfoPlist.xcstrings` (проверьте, что переведены на 6 языков).
- [x] `AppLinks.support` / `privacyPolicy` указывают на сайт (N-25). ⬜ `appStoreReview` и `isReviewAvailable = true` — **после** появления App Store ID (§1, поле Apple ID).
- ⬜ Опубликовать сайт `https://hakobghlijyan.github.io/NoirStudio/` (по `AI-Site-Prompt.md`) **до** отправки на ревью: ссылки Privacy и Support должны открываться.
- ⬜ CloudKit: **Deploy Schema Changes → Production** (`CloudKit-TestPlan.md`, §0a и §0) — иначе в TestFlight/App Store синхронизация молчит.
- ⬜ После N-26 (App Lock) — добавить его в листинг и пересобрать Build.

## 1. Запись приложения / App record
1. ASC ▸ **Apps ▸ +** ▸ New App: Platforms **iOS**; Name `Noir Studio`; Primary Language **English (U.S.)**; Bundle ID — выбрать; SKU `NoirStudioApp`; User Access: Full.
2. Скопировать **Apple ID** приложения (число, App Information) — нужен для `appStoreReview` (`https://apps.apple.com/app/id<число>?action=write-review`).
3. Локализации: добавить Russian, French, Spanish, Italian, German.

## 2. App Information
- Name, Subtitle, Category: Photo & Video (+ вторая по желанию) — из `AppStore-Listing.md`.
- Content Rights: приложение **не содержит стороннего контента** (фото пользователя) → «No».
- Age Rating: анкета — все пункты «None / No» (нет насилия, азарта, UGC, неограниченного веба); результат **4+**.

## 3. App Privacy (анкета «Data Types») — Noir Studio
Ответ: **«No, we do not collect data from this app» → Data Not Collected**. Обоснование (для себя и на случай вопросов ревью):
| Что есть в приложении | Почему это не «сбор» |
|---|---|
| Фото, профиль (имя, ник, фото, e-mail из Sign in with Apple), достижения | хранятся на устройстве и в **личной** базе iCloud пользователя (CloudKit private); разработчик доступа не имеет |
| Покупки, баланс Pro-использований | StoreKit/Apple; баланс в Keychain на устройстве |
| Геоданные фото | читаются из метаданных выбранного пользователем фото, на сервер разработчика не уходят; названия мест — Apple Geocoding |
| Логи | локальные (`os.Logger`), не выгружаются |
| Аналитика, реклама, SDK третьих сторон | отсутствуют |
Если позже добавится аналитика, краши-репорты или сервер — анкету и `PrivacyInfo.xcprivacy` менять **до** релиза.
- Privacy Policy URL: `https://hakobghlijyan.github.io/NoirStudio/#privacy`.

## 4. Цена и доступность / Pricing and availability
- Price: **Free**. Availability: все страны (или список). 
- Business ▸ Agreements: **Paid Apps Agreement** Active + Tax + Banking (нужно для покупок).

## 5. Покупки / In-app purchases
Создать 6 продуктов по `StoreKit-ASC.md` (§5), статус каждого — **Ready to Submit**.

## 6. Версия 1.0.0 — страница
1. Screenshots (по `Media-Checklist.md`), Promotional Text, Description, Keywords, Support URL, Marketing URL, Copyright — на каждом из 6 языков.
2. **In-App Purchases and Subscriptions ▸ +** — прикрепить все 6.
3. Build — выбрать загруженную сборку (см. §7).
4. **App Review Information:** контакт, Sign-in required = выкл, Notes — из `Review-Notes.md`. 
5. Version Release: **Manually release this version**.
6. **Add for Review → Submit**.

## 7. Сборка и TestFlight
1. Xcode ▸ схема **NoirStudioApp** ▸ Edit Scheme ▸ Run/Archive ▸ Options ▸ **StoreKit Configuration = None** (иначе «покупки» в TestFlight не проверят настоящий StoreKit).
2. Destination **Any iOS Device (arm64)** ▸ **Product ▸ Archive** ▸ Distribute App ▸ App Store Connect ▸ Upload. Build number увеличивать при каждой загрузке.
3. Ждать обработки (письмо / статус «Complete»); **Export Compliance** — уже «No» из Info.plist.
4. TestFlight ▸ **Internal Testing** — добавить себя, установить сборку; для внешних — External Testing + Beta App Review (нужны Beta Description, e-mail, Review Notes — те же).
5. **Sandbox:** Settings ▸ Developer ▸ Sandbox Apple Account (iOS 18+) или тестер в ASC ▸ Users and Access ▸ Sandbox. В TestFlight покупки идут по Sandbox-правилам: подписки ускорены (месяц ≈ 5 минут, 7 дней ≈ 3 минуты), продлеваются до 6 раз.
6. Прогнать чек-лист §8.

## 8. Чек-лист TestFlight / TestFlight checklist
| # | Проверка | Ожидаемо | Результат |
|---|---|---|---|
| 1 | Чистая установка → онбординг | Welcome → тур (7) → экран разрешений (камера, «Фото», уведомления) → paywall | ⬜ |
| 2 | Paywall: Monthly / Yearly / Lifetime | цена, «7 days free», условия, Terms и Privacy открываются, Restore | ⬜ |
| 3 | Monthly: «Try Free for 7 Days» | Pro включается, баннер «Pro trial», дата окончания | ⬜ |
| 4 | Yearly после Monthly | апгрейд без повторного триала | ⬜ |
| 5 | Конец триала / напоминание | локальное уведомление за 2 дня (в Sandbox ускорено) | ⬜ |
| 6 | Lifetime | Pro навсегда, после переустановки — Restore Purchases возвращает | ⬜ |
| 7 | Паки Small / Medium / Large | баланс +25 / +50 / +100, paywall закрывается | ⬜ |
| 8 | Использование пака: Pro-фильтр → Save | алерт «Saving will use N of your Pro uses», баланс уменьшается | ⬜ |
| 9 | Free: 50 фото | при лимите сохранение недоступно, подсказка удалить старые | ⬜ |
| 10 | Redeem Code | системный лист; код действует | ⬜ |
| 11 | iCloud (Pro): Settings ▸ iCloud | фото и профиль появляются на втором устройстве — `CloudKit-TestPlan.md` | ⬜ |
| 12 | Окончание Pro | данные остаются; iCloud на паузе, баннер | ⬜ |
| 13 | Камера (свайп и кнопка), отказ в разрешении | понятное сообщение, переход в Settings | ⬜ |
| 14 | Виджеты (4) и Control Center (камера, редактор) | открывают нужный экран, холодный и тёплый старт | ⬜ |
| 15 | Профиль, достижения, Sign in with Apple | работают без аккаунта; Reset | ⬜ |
| 16 | Иконки приложения (6), тема, акцент | меняются; Pro-цвета заблокированы в Free | ⬜ |
| 17 | iPad и Mac (Designed for iPad): окно, портрет/ландшафт | нет обрезаний; Stage Manager | ⬜ |
| 18 | Языки: en, ru, fr, es, it, de | нет обрезанных строк на paywall и в онбординге; крупный Dynamic Type | ⬜ |
| 19 | Доступность: VoiceOver на paywall, редакторе, Photos | подписи у иконок-кнопок | ⬜ |
| 20 | Светлая / тёмная тема | оба режима читаемы | ⬜ |

## 9. Если ревью отклонило / If rejected
- 2.1 (нужна информация) — ответить в Resolution Center текстом из `Review-Notes.md`, §2; приложить запись экрана.
- 3.1.2 (подписки) — убедиться, что на paywall видны цена, срок, автопродление, отмена, Terms, Privacy; в Description — условия (есть).
- 5.1.1 (приватность) — ссылка на политику открывается; usage descriptions честные.
- Не удалять и не пересоздавать продукты — править текст/скриншот и отправлять заново.
