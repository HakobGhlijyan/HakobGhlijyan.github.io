/**
 * Noir Studio — main.js
 * Architecture replicated from Filter Studio split-screen system.
 * Handles: i18n (6 languages), panel switching, interactive preview hover/click,
 * model filter tabs, mobile hamburger menu, and hash navigation.
 */

// =========================================================================
// i18n DICTIONARIES (6 Languages: en, ru, fr, de, es, it)
// =========================================================================
const dictionaries = {
  "en": {
    "portfolio": "Portfolio",
    "features": "Features",
    "screens": "Screens",
    "guideLabel": "Overview",
    "about": "About",
    "support": "Support",
    "privacy": "Privacy",
    "comingSoon": "Coming Soon",
    "getOnAppStore": "Coming Soon to App Store",
    "featuresHeader": "Noir Studio for iPhone & iPad · Core Image & SwiftData",
    "liveTitle": "Coming Soon on the App Store",
    "liveDesc": "A calm photo studio for iPhone and iPad: shoot with a swipe, edit with live filters, keep every version — in your own black-and-white style.",
    "liveQr": "Scan to download",
    "hoverInspect": "Hover module to inspect",
    "achTitle": "12 Achievements · Bronze to Gold",
    "achSub": "Profile Badges",
    "screenLabel": "Showcase & Screens",
    "screenTitle": "Explore Noir Studio across iPhone & iPad",
    "filterAll": "All Devices",
    "filterDuo": "iPhone Duo",
    "filterIphone": "iPhone 18 Pro Max",
    "filterIpad": "iPad Pro",
    "guideTitle": "Complete Onboarding Tour",
    "guideDesc": "The full guide from Settings → Help, step by step.",
    "ideaLabel": "The philosophy",
    "storyTitle": "Calm creative flow. Zero compromise.",
    "storyLead": "A fast, private studio with live Core Image filters, non-destructive versions and your own watermark — no account, no ads, no tracking.",
    "storyCardTitle": "About Noir Studio",
    "storyText": "Noir Studio is an independent photo studio for iPhone and iPad, made by Hakob Ghlijyan. It started with one idea: a calm place to shoot, edit and keep photos with a strong black-and-white look.<br><br>Shoot with a swipe, apply live filters, crop, tune the light and sign your work. Every save is a separate version, so the original stays untouched. Saved photos live in Photos and Collections, where insights show how your library grows.<br><br>Your profile is only a name and a photo to keep your achievements — there is no account. Twelve badges, from Bronze to Gold, reward shooting, editing and organising. Sync through iCloud is optional and uses your own private iCloud.<br><br>Start free with the Original, Noir and Mono filters, crop and up to 50 saved photos. Pro unlocks every filter and tool, Pro accent colours, iCloud sync and unlimited photos — monthly, yearly, lifetime, or a pack of Pro uses with no subscription.",
    "pillar1": "Shoot & Filter",
    "pillar2": "Version & Keep",
    "pillar3": "Achieve & Sync",
    "archTitle": "Architecture Highlights",
    "archSub": "Engineered for iOS & iPadOS 18+",
    "arch1": "Core Image filters and a custom camera pipeline",
    "arch2": "Non-destructive versions",
    "arch3": "SwiftData with CloudKit private database",
    "arch4": "StoreKit 2 with Free and Pro, widgets and Control Center",
    "stat1Val": "100%",
    "stat1Lbl": "On-Device Native",
    "stat2Val": "0",
    "stat2Lbl": "Data Trackers",
    "stat3Val": "iCloud",
    "stat3Lbl": "Private SwiftData Sync",
    "supportTitle": "How can we help?",
    "supportLead": "Send a question, bug report, suggestion, or privacy request. We respond directly by email.",
    "talk": "Talk to the developer.",
    "supportContact": "Use the form or email <a href=\"mailto:hakobghlijyan@gmail.com\" style=\"color:var(--green); text-decoration:underline;\">hakobghlijyan@gmail.com</a>.",
    "supportName": "Name",
    "supportEmail": "Email",
    "supportMessage": "Message",
    "supportSend": "Send Message →",
    "faqTitle": "Frequently Asked Questions",
    "privacyEyebrow": "YOUR PRIVACY MATTERS",
    "privacyTitle": "Your privacy matters",
    "privacyLead": "Last updated: December 2026 · Native iOS 18+ Architecture",
    "privacyBannerTitle": "Zero Personal Data Collection",
    "privacyBannerText": "Noir Studio has no accounts, no ads, no analytics and no tracking. Your photos, edits and profile stay on your device or in your own iCloud.",
    "footerCopy": "© 2026 Hakob Ghlijyan · Noir Studio is built with Apple Core Image & SwiftData.",
    "canvasAboutTitle": "Noir Studio Ecosystem",
    "canvasAboutSub": "iPhone & iPad Native Architecture · Black-and-White Studio",
    "canvasSupportTitle": "Support & User Inquiries",
    "canvasSupportSub": "Direct developer assistance · hakobghlijyan@gmail.com",
    "canvasPrivacyTitle": "100% On-Device Native Privacy",
    "canvasPrivacySub": "Zero data tracking · Zero telemetry · SwiftData & CloudKit",
    "feat1Title": "Shoot with a swipe",
    "feat1Sub": "On the Editor tab, swipe right or tap the camera button to open the camera instantly.",
    "feat1Tag": "Camera",
    "feat2Title": "Everything for your photo",
    "feat2Sub": "Pick a photo, add a filter, crop, tune the light and stamp a signature — all in one editor.",
    "feat2Tag": "Editor",
    "feat3Title": "Your photo library",
    "feat3Sub": "Saved photos live in Photos and Collections: search, group, compare versions and see how your library grows.",
    "feat3Tag": "Library",
    "feat4Title": "Profile and achievements",
    "feat4Sub": "Add your name and photo, then collect badges from Bronze to Gold as you shoot, edit and organize.",
    "feat4Tag": "Profile",
    "feat5Title": "Keep it in iCloud",
    "feat5Sub": "Choose where to store your data: on this device or in iCloud, to have your photos and profile on all your devices.",
    "feat5Tag": "CloudKit",
    "feat6Title": "Free and Pro",
    "feat6Sub": "Start free. Pro unlocks every filter, crop, adjustment, watermark and iCloud sync — as a subscription, Lifetime, or one-time packs.",
    "feat6Tag": "StoreKit 2",
    "feat7Title": "Settings and shortcuts",
    "feat7Sub": "Choose theme, accent and app icon. Add widgets and Control Center buttons to open the camera or editor in one tap.",
    "feat7Tag": "Shortcuts",
    "guide1Title": "Shoot with a swipe",
    "guide1Text": "On the Editor tab, swipe right or tap the camera button to open the camera instantly.",
    "guide2Title": "Pick any photo",
    "guide2Text": "Tap Open Editor and choose a picture from your library, or drop one in.",
    "guide3Title": "Filters in one swipe",
    "guide3Text": "Swipe through Noir, Mono and more and see the result live on your photo.",
    "guide4Title": "Crop and flip",
    "guide4Text": "Choose an aspect ratio, crop and flip with a precise dial.",
    "guide5Title": "Fine-tune the light",
    "guide5Text": "Adjust brightness, contrast and saturation with smooth sliders.",
    "guide6Title": "Add a watermark",
    "guide6Text": "Stamp your photo with camera info, location or the Noir signature.",
    "guide7Title": "Save in your quality",
    "guide7Text": "Choose the JPEG quality in Settings. It applies to newly saved photos; the original stays untouched.",
    "guide8Title": "Your library",
    "guide8Text": "Saved photos live in Photos: search, filter, group and compare versions.",
    "guide9Title": "Collections and insights",
    "guide9Text": "Albums, trends and activity show how your library grows.",
    "guide10Title": "Your profile",
    "guide10Text": "Set your name, nickname and photo. Signing in with Apple is optional and only fills in your details.",
    "guide11Title": "Collect achievements",
    "guide11Text": "Twelve badges with Bronze, Silver and Gold levels. Tap a badge to see your progress; Gold comes with fireworks.",
    "guide12Title": "Keep it in iCloud",
    "guide12Text": "Choose where to store your data: on this device or in iCloud, to have your photos and profile on all your devices.",
    "guide13Title": "Free and Pro",
    "guide13Text": "Start free. Pro unlocks every filter, crop, adjustment, watermark and iCloud sync — as a subscription, Lifetime, or one-time packs.",
    "guide14Title": "Restore and promo codes",
    "guide14Text": "In Settings you can restore purchases, redeem an App Store offer code and manage your subscription.",
    "guide15Title": "Make it yours",
    "guide15Text": "Light, dark or automatic theme, your accent color and an alternative app icon.",
    "guide16Title": "Widgets",
    "guide16Text": "Add Editor, Recent Photos, Counters and Trend widgets to your Home Screen.",
    "guide17Title": "Control Center",
    "guide17Text": "Add the Camera and Editor controls to open Noir Studio straight from Control Center.",
    "guide18Title": "Private by design",
    "guide18Text": "Processing happens on your device. Manage access in Settings, and delete your data or reset preferences anytime.",
    "faq1q": "What is Noir Studio?",
    "faq1a": "A photo studio for iPhone and iPad: a swipe-to-open camera, live filters, crop, light and colour tools, watermarks, versions, collections, achievements and optional iCloud sync.",
    "faq2q": "Are my photos ever uploaded to external servers?",
    "faq2a": "No. Photos are processed on your device. If you turn on iCloud sync, data goes to your own private iCloud (CloudKit), which the developer cannot access.",
    "faq3q": "Do I need an account?",
    "faq3a": "No. Your profile is just a name and a photo kept on your device (and in your iCloud if you sync). Signing in with Apple is optional and only fills in your details.",
    "faq4q": "How does non-destructive versioning work?",
    "faq4a": "The original is never changed. Each save creates a new version with its filter, crop, adjustments and watermark; you can open, compare and share any version.",
    "faq5q": "What is free and what is Pro?",
    "faq5a": "Free: the camera, Original, Noir and Mono filters, crop and flip, Photos, Collections, widgets, themes and up to 50 saved photos. Pro: every filter, brightness, contrast, saturation, watermark, Pro accent colours, iCloud sync and unlimited photos.",
    "faq6q": "What are Pro uses?",
    "faq6a": "A pack of Pro uses lets you use Pro filters and tools without a subscription: one use is one Pro filter or tool in a saved photo. Packs of 25, 50 and 100 never expire.",
    "faq7q": "How do I cancel, restore or redeem a code?",
    "faq7a": "Cancel in Settings → Apple Account → Subscriptions. Restore purchases and redeem App Store offer codes in the app: Settings → Purchases.",
    "faq8q": "Which devices and iOS versions are supported?",
    "faq8a": "iPhone and iPad with iOS or iPadOS 18.0 or later. The app also runs on Mac with Apple silicon as an iPad app.",
    "faq9q": "How do I request a feature or report a bug?",
    "faq9a": "Write to hakobghlijyan@gmail.com or use the form on this page. Tell us your device, iOS version and what happened.",
    "policyTitle1": "1. Summary",
    "policyBody1": "Noir Studio has no accounts, no ads, no analytics and no tracking. Your photos, edits and profile stay on your device or in your own iCloud.",
    "policyTitle2": "2. Who We Are",
    "policyBody2": "Noir Studio is made by Hakob Ghlijyan, an independent developer. Contact: hakobghlijyan@gmail.com.",
    "policyTitle3": "3. What the App Stores",
    "policyBody3": "On your device: photos you save, their versions and edits, your profile (name, nickname, photo, optional e-mail from Sign in with Apple), achievements, settings and a purchase-status cache in the Keychain. The developer receives none of it.",
    "policyTitle4": "4. iCloud",
    "policyBody4": "If you choose iCloud, this data syncs through your private CloudKit database. It is tied to your Apple Account and is not accessible to the developer.",
    "policyTitle5": "5. Camera and Photos",
    "policyBody5": "The camera is used only to take the photos you choose to take. Photos access is used to import the photos you pick and to save your edits. Both are optional and can be changed in Settings.",
    "policyTitle6": "6. Location",
    "policyBody6": "If a photo has location data, the app can show it in Info and in a watermark. Place names are looked up through Apple’s geocoding service. Location is never sent to the developer.",
    "policyTitle7": "7. Notifications",
    "policyBody7": "The app can send one local reminder before a free trial ends. It is created on your device and can be turned off in Settings.",
    "policyTitle8": "8. Purchases",
    "policyBody8": "Payments are handled by Apple. The app only learns whether you have Pro and keeps the balance of your Pro uses in the Keychain on your device.",
    "policyTitle9": "9. What We Do NOT Do",
    "policyBody9": "No tracking, no advertising, no third-party analytics or SDKs, no selling or sharing of data, no profiling.",
    "policyTitle10": "10. Diagnostic Logs",
    "policyBody10": "Logs stay on your device and contain no personal data or secrets. Nothing is uploaded.",
    "policyTitle11": "11. Data Export and Deletion",
    "policyBody11": "Export and share keep your photo data. Recently Deleted keeps removed photos for 3 days. In Settings you can delete all data or reset preferences, and in Profile you can reset your profile.",
    "policyTitle12": "12. Children",
    "policyBody12": "The app does not knowingly collect data from anyone, including children.",
    "policyTitle13": "13. Security",
    "policyBody13": "Data stays in the app sandbox, the Keychain and your private iCloud, protected by Apple’s security.",
    "policyTitle14": "14. This Website",
    "policyBody14": "This site is static. It has no tracking cookies and no analytics.",
    "policyTitle15": "15. Contact",
    "policyBody15": "Questions about privacy: hakobghlijyan@gmail.com."
  },
  "ru": {
    "portfolio": "Портфолио",
    "features": "Возможности",
    "screens": "Экраны",
    "guideLabel": "Обзор",
    "about": "О приложении",
    "support": "Поддержка",
    "privacy": "Конфиденциальность",
    "comingSoon": "Скоро в App Store",
    "getOnAppStore": "Скоро в App Store",
    "featuresHeader": "Noir Studio для iPhone и iPad · Core Image и SwiftData",
    "liveTitle": "Скоро в App Store",
    "liveDesc": "Спокойная фотостудия для iPhone и iPad: снимайте свайпом, правьте с живыми фильтрами, храните каждую версию — в своём чёрно-белом стиле.",
    "liveQr": "Сканируйте QR",
    "hoverInspect": "Наведите на элемент для просмотра",
    "achTitle": "12 достижений · от Бронзы до Золота",
    "achSub": "Значки профиля",
    "screenLabel": "Экраны и устройства",
    "screenTitle": "Noir Studio на iPhone и iPad",
    "filterAll": "Все устройства",
    "filterDuo": "iPhone Duo",
    "filterIphone": "iPhone 18 Pro Max",
    "filterIpad": "iPad Pro",
    "guideTitle": "Полный тур по приложению",
    "guideDesc": "Полный гайд из «Настройки → Справка», шаг за шагом.",
    "ideaLabel": "Философия",
    "storyTitle": "Спокойное творчество. Без компромиссов.",
    "storyLead": "Быстрая и приватная студия: живые фильтры Core Image, версии без потерь и ваш водяной знак — без аккаунта, рекламы и слежки.",
    "storyCardTitle": "О Noir Studio",
    "storyText": "Noir Studio — независимая фотостудия для iPhone и iPad от Hakob Ghlijyan. Всё началось с одной идеи: спокойное место, где можно снимать, править и хранить фото с выразительным чёрно-белым характером.<br><br>Снимайте свайпом, применяйте живые фильтры, кадрируйте, настраивайте свет и подписывайте работы. Каждое сохранение — отдельная версия, оригинал остаётся нетронутым. Сохранённые фото живут во вкладках «Фото» и «Коллекции», где статистика показывает рост библиотеки.<br><br>Профиль — это только имя и фото для ваших достижений; аккаунта нет. Двенадцать значков от бронзы до золота отмечают съёмку, правку и порядок. Синхронизация через iCloud необязательна и использует ваш личный iCloud.<br><br>Начните бесплатно: фильтры Original, Noir и Mono, обрезка и до 50 сохранённых фото. Pro открывает все фильтры и инструменты, Pro-цвета, iCloud и безлимит фото — на месяц, год, навсегда или набором Pro-использований без подписки.",
    "pillar1": "Снимайте и фильтруйте",
    "pillar2": "Версии и порядок",
    "pillar3": "Достижения и синхронизация",
    "archTitle": "Технологии",
    "archSub": "Создано для iOS и iPadOS 18+",
    "arch1": "Фильтры Core Image и собственный конвейер камеры",
    "arch2": "Версии без потерь",
    "arch3": "SwiftData и приватная база CloudKit",
    "arch4": "StoreKit 2 (Free и Pro), виджеты и Пункт управления",
    "stat1Val": "100%",
    "stat1Lbl": "нативно, на устройстве",
    "stat2Val": "0",
    "stat2Lbl": "трекеров данных",
    "stat3Val": "iCloud",
    "stat3Lbl": "Приватный SwiftData Sync",
    "supportTitle": "Чем помочь?",
    "supportLead": "Отправьте вопрос, сообщение об ошибке, идею или запрос по приватности. Мы отвечаем напрямую по почте.",
    "talk": "Связаться с разработчиком.",
    "supportContact": "Заполните форму или напишите на <a href=\"mailto:hakobghlijyan@gmail.com\" style=\"color:var(--green); text-decoration:underline;\">hakobghlijyan@gmail.com</a>.",
    "supportName": "Имя",
    "supportEmail": "E-mail",
    "supportMessage": "Сообщение",
    "supportSend": "Отправить →",
    "faqTitle": "Частые вопросы",
    "privacyEyebrow": "ВАША ПРИВАТНОСТЬ ВАЖНА",
    "privacyTitle": "Ваша конфиденциальность важна",
    "privacyLead": "Обновлено: декабрь 2026 · Native iOS 18+ Architecture",
    "privacyBannerTitle": "Никаких персональных данных",
    "privacyBannerText": "В Noir Studio нет аккаунтов, рекламы, аналитики и отслеживания. Ваши фото, правки и профиль остаются на устройстве или в вашем личном iCloud.",
    "footerCopy": "© 2026 Hakob Ghlijyan · Noir Studio создана на Apple Core Image и SwiftData.",
    "canvasAboutTitle": "Экосистема Noir Studio",
    "canvasAboutSub": "Нативная архитектура iPhone и iPad · Чёрно-белая студия",
    "canvasSupportTitle": "Поддержка и вопросы",
    "canvasSupportSub": "Прямая помощь разработчика · hakobghlijyan@gmail.com",
    "canvasPrivacyTitle": "100% локальная приватность",
    "canvasPrivacySub": "Без трекеров · Без телеметрии · SwiftData и CloudKit",
    "feat1Title": "Съёмка свайпом",
    "feat1Sub": "На вкладке «Редактор» смахните вправо или нажмите кнопку камеры — камера откроется мгновенно.",
    "feat1Tag": "Camera",
    "feat2Title": "Всё для вашего снимка",
    "feat2Sub": "Выберите фото, добавьте фильтр, кадрируйте, настройте свет и поставьте подпись — всё в одном редакторе.",
    "feat2Tag": "Editor",
    "feat3Title": "Ваша медиатека",
    "feat3Sub": "Сохранённые фото — во вкладках «Фото» и «Коллекции»: поиск, группировка, сравнение версий и динамика медиатеки.",
    "feat3Tag": "Library",
    "feat4Title": "Профиль и достижения",
    "feat4Sub": "Добавьте имя и фото и собирайте значки от бронзы до золота — за съёмку, редактирование и порядок в медиатеке.",
    "feat4Tag": "Profile",
    "feat5Title": "Храните в iCloud",
    "feat5Sub": "Выберите, где хранить данные: на этом устройстве или в iCloud, чтобы фото и профиль были на всех ваших устройствах.",
    "feat5Tag": "CloudKit",
    "feat6Title": "Бесплатно и Pro",
    "feat6Sub": "Начните бесплатно. Pro открывает все фильтры, кадрирование, настройки, водяной знак и iCloud — по подписке, Lifetime или разовыми паками.",
    "feat6Tag": "StoreKit 2",
    "feat7Title": "Настройки и быстрый доступ",
    "feat7Sub": "Выберите тему, акцент и иконку. Добавьте виджеты и кнопки Пункта управления, чтобы открыть камеру или редактор одним касанием.",
    "feat7Tag": "Shortcuts",
    "guide1Title": "Съёмка свайпом",
    "guide1Text": "На вкладке «Редактор» смахните вправо или нажмите кнопку камеры — камера откроется мгновенно.",
    "guide2Title": "Выберите любое фото",
    "guide2Text": "Нажмите «Открыть редактор» и выберите снимок из медиатеки — или перетащите его.",
    "guide3Title": "Фильтры одним свайпом",
    "guide3Text": "Листайте Noir, Mono и другие — результат сразу виден на вашем фото.",
    "guide4Title": "Кадрирование и отражение",
    "guide4Text": "Выберите пропорции, обрежьте и отразите кадр с помощью точного диска.",
    "guide5Title": "Тонкая настройка света",
    "guide5Text": "Настраивайте яркость, контраст и насыщенность плавными ползунками.",
    "guide6Title": "Добавьте водяной знак",
    "guide6Text": "Добавьте на снимок данные камеры, место съёмки или подпись Noir.",
    "guide7Title": "Сохраняйте в нужном качестве",
    "guide7Text": "Выберите качество JPEG в Настройках. Оно применяется к новым сохранённым фото; оригинал не меняется.",
    "guide8Title": "Ваша медиатека",
    "guide8Text": "Сохранённые фото лежат во вкладке «Фото»: поиск, фильтры, группировка и сравнение версий.",
    "guide9Title": "Подборки и статистика",
    "guide9Text": "Альбомы, тренды и активность показывают, как растёт ваша медиатека.",
    "guide10Title": "Ваш профиль",
    "guide10Text": "Укажите имя, ник и фото. Вход через Apple необязателен и лишь подставляет ваши данные.",
    "guide11Title": "Собирайте достижения",
    "guide11Text": "Двенадцать значков с уровнями бронза, серебро и золото. Коснитесь значка, чтобы увидеть прогресс; золото — с салютом.",
    "guide12Title": "Храните в iCloud",
    "guide12Text": "Выберите, где хранить данные: на этом устройстве или в iCloud, чтобы фото и профиль были на всех ваших устройствах.",
    "guide13Title": "Бесплатно и Pro",
    "guide13Text": "Начните бесплатно. Pro открывает все фильтры, кадрирование, настройки, водяной знак и iCloud — по подписке, Lifetime или разовыми паками.",
    "guide14Title": "Восстановление и промокоды",
    "guide14Text": "В Настройках можно восстановить покупки, ввести промокод App Store и управлять подпиской.",
    "guide15Title": "Настройте под себя",
    "guide15Text": "Светлая, тёмная или автоматическая тема, свой акцентный цвет и альтернативная иконка приложения.",
    "guide16Title": "Виджеты",
    "guide16Text": "Добавьте на экран «Домой» виджеты «Редактор», «Недавние фото», «Счётчики» и «Динамика».",
    "guide17Title": "Пункт управления",
    "guide17Text": "Добавьте кнопки «Камера» и «Редактор» и открывайте Noir Studio прямо из Пункта управления.",
    "guide18Title": "Приватность по умолчанию",
    "guide18Text": "Обработка идёт на вашем устройстве. Доступ настраивается в Настройках; данные можно удалить, а настройки — сбросить в любой момент.",
    "faq1q": "Что такое Noir Studio?",
    "faq1a": "Фотостудия для iPhone и iPad: камера со свайпом, живые фильтры, обрезка, свет и цвет, водяные знаки, версии, коллекции, достижения и необязательная синхронизация iCloud.",
    "faq2q": "Загружаются ли мои фото на внешние серверы?",
    "faq2a": "Нет. Фото обрабатываются на вашем устройстве. Если включить iCloud, данные попадут в ваш личный iCloud (CloudKit), к которому у разработчика нет доступа.",
    "faq3q": "Нужен ли аккаунт?",
    "faq3a": "Нет. Профиль — это только имя и фото на вашем устройстве (и в вашем iCloud, если включена синхронизация). Вход через Apple необязателен и лишь заполняет ваши данные.",
    "faq4q": "Как работают версии без потерь?",
    "faq4a": "Оригинал никогда не меняется. Каждое сохранение создаёт новую версию с фильтром, обрезкой, настройками и водяным знаком; любую версию можно открыть, сравнить и отправить.",
    "faq5q": "Что бесплатно, а что Pro?",
    "faq5a": "Бесплатно: камера, фильтры Original, Noir и Mono, обрезка и зеркало, «Фото», «Коллекции», виджеты, темы и до 50 сохранённых фото. Pro: все фильтры, яркость, контраст, насыщенность, водяной знак, Pro-цвета, iCloud и безлимит фото.",
    "faq6q": "Что такое Pro-использования?",
    "faq6a": "Набор Pro-использований позволяет пользоваться Pro-фильтрами и инструментами без подписки: одно использование — один Pro-фильтр или инструмент в сохранённом фото. Наборы по 25, 50 и 100 не сгорают.",
    "faq7q": "Как отменить подписку, восстановить покупки или ввести код?",
    "faq7a": "Отмена — в «Настройки → Apple Account → Подписки». Восстановление покупок и ввод промокода App Store — в приложении: «Настройки → Покупки».",
    "faq8q": "Какие устройства и версии iOS поддерживаются?",
    "faq8a": "iPhone и iPad с iOS или iPadOS 18.0 и новее. На Mac с чипом Apple приложение работает как приложение для iPad.",
    "faq9q": "Как предложить функцию или сообщить об ошибке?",
    "faq9a": "Напишите на hakobghlijyan@gmail.com или используйте форму на этой странице. Укажите устройство, версию iOS и что произошло.",
    "policyTitle1": "1. Кратко",
    "policyBody1": "В Noir Studio нет аккаунтов, рекламы, аналитики и слежки. Ваши фото, правки и профиль остаются на устройстве или в вашем iCloud.",
    "policyTitle2": "2. Кто мы",
    "policyBody2": "Noir Studio создал независимый разработчик Hakob Ghlijyan. Контакт: hakobghlijyan@gmail.com.",
    "policyTitle3": "3. Что хранит приложение",
    "policyBody3": "На вашем устройстве: сохранённые фото, их версии и правки, профиль (имя, ник, фото, необязательный e-mail из «Входа через Apple»), достижения, настройки и кэш статуса покупок в Связке ключей. Разработчик ничего из этого не получает.",
    "policyTitle4": "4. iCloud",
    "policyBody4": "Если вы выберете iCloud, эти данные синхронизируются через вашу приватную базу CloudKit. Она связана с вашим Apple Account и недоступна разработчику.",
    "policyTitle5": "5. Камера и «Фото»",
    "policyBody5": "Камера используется только для снимков, которые вы делаете. Доступ к «Фото» нужен, чтобы импортировать выбранные снимки и сохранять правки. Оба разрешения необязательны и меняются в «Настройках».",
    "policyTitle6": "6. Геопозиция",
    "policyBody6": "Если у фото есть геоданные, приложение может показать их в «Информации» и в водяном знаке. Названия мест определяются через сервис геокодирования Apple. Геопозиция никогда не отправляется разработчику.",
    "policyTitle7": "7. Уведомления",
    "policyBody7": "Приложение может прислать одно локальное напоминание до конца пробного периода. Оно создаётся на устройстве и отключается в «Настройках».",
    "policyTitle8": "8. Покупки",
    "policyBody8": "Оплату обрабатывает Apple. Приложение узнаёт только, есть ли у вас Pro, и хранит баланс Pro-использований в Связке ключей на вашем устройстве.",
    "policyTitle9": "9. Чего мы НЕ делаем",
    "policyBody9": "Никакой слежки и рекламы, сторонней аналитики и SDK, продажи или передачи данных, профилирования.",
    "policyTitle10": "10. Диагностические журналы",
    "policyBody10": "Журналы остаются на устройстве, не содержат персональных данных и секретов. Ничего не выгружается.",
    "policyTitle11": "11. Экспорт и удаление данных",
    "policyBody11": "Экспорт и «Поделиться» сохраняют данные фото. «Недавно удалённые» хранят удалённые фото 3 дня. В «Настройках» можно удалить все данные или сбросить предпочтения, а в «Профиле» — сбросить профиль.",
    "policyTitle12": "12. Дети",
    "policyBody12": "Приложение не собирает данные ни у кого, включая детей.",
    "policyTitle13": "13. Безопасность",
    "policyBody13": "Данные остаются в песочнице приложения, Связке ключей и вашем приватном iCloud под защитой Apple.",
    "policyTitle14": "14. Этот сайт",
    "policyBody14": "Сайт статичен: без трекинговых cookie и аналитики.",
    "policyTitle15": "15. Контакты",
    "policyBody15": "Вопросы о конфиденциальности: hakobghlijyan@gmail.com."
  },
  "fr": {
    "portfolio": "Portfolio",
    "features": "Fonctions",
    "screens": "Écrans",
    "guideLabel": "Aperçu",
    "about": "À propos",
    "support": "Assistance",
    "privacy": "Confidentialité",
    "comingSoon": "Bientôt disponible",
    "getOnAppStore": "Bientôt sur l’App Store",
    "featuresHeader": "Noir Studio pour iPhone et iPad · Core Image & SwiftData",
    "liveTitle": "Bientôt sur l’App Store",
    "liveDesc": "Un studio photo serein pour iPhone et iPad : photographiez d’un balayage, retouchez avec des filtres en direct, gardez chaque version — dans votre style noir et blanc.",
    "liveQr": "Scannez le QR",
    "hoverInspect": "Survolez un module",
    "achTitle": "12 succès · du Bronze à l’Or",
    "achSub": "Badges du profil",
    "screenLabel": "Écrans et appareils",
    "screenTitle": "Découvrez Noir Studio sur iPhone et iPad",
    "filterAll": "Tous",
    "filterDuo": "iPhone Duo",
    "filterIphone": "iPhone 18 Pro Max",
    "filterIpad": "iPad Pro",
    "guideTitle": "Visite guidée complète",
    "guideDesc": "Le guide complet de Réglages → Aide, étape par étape.",
    "ideaLabel": "La philosophie",
    "storyTitle": "Une création sereine. Zéro compromis.",
    "storyLead": "Un studio rapide et privé avec des filtres Core Image en direct, des versions non destructives et votre propre filigrane — sans compte, sans publicité, sans suivi.",
    "storyCardTitle": "À propos de Noir Studio",
    "storyText": "Noir Studio est un studio photo indépendant pour iPhone et iPad, créé par Hakob Ghlijyan. Tout part d’une idée : un lieu serein pour photographier, retoucher et garder ses photos avec un fort caractère noir et blanc.<br><br>Photographiez d’un balayage, appliquez des filtres en direct, recadrez, réglez la lumière et signez vos images. Chaque enregistrement est une version distincte : l’original reste intact. Les photos enregistrées se trouvent dans Photos et Collections, où les statistiques montrent la croissance de votre photothèque.<br><br>Votre profil n’est qu’un nom et une photo pour conserver vos succès — il n’y a pas de compte. Douze badges, du bronze à l’or, récompensent la prise de vue, la retouche et l’organisation. La synchronisation iCloud est facultative et utilise votre iCloud privé.<br><br>Commencez gratuitement avec les filtres Original, Noir et Mono, le recadrage et jusqu’à 50 photos enregistrées. Pro débloque tous les filtres et outils, les couleurs d’accent Pro, iCloud et un nombre de photos illimité — au mois, à l’année, à vie, ou avec un pack d’usages Pro sans abonnement.",
    "pillar1": "Photographier et filtrer",
    "pillar2": "Versions et conservation",
    "pillar3": "Succès et synchronisation",
    "archTitle": "Points techniques",
    "archSub": "Conçu pour iOS et iPadOS 18+",
    "arch1": "Filtres Core Image et pipeline caméra personnalisé",
    "arch2": "Versions non destructives",
    "arch3": "SwiftData avec la base privée CloudKit",
    "arch4": "StoreKit 2 (Gratuit et Pro), widgets et Centre de contrôle",
    "stat1Val": "100 %",
    "stat1Lbl": "natif, sur l’appareil",
    "stat2Val": "0",
    "stat2Lbl": "traceur de données",
    "stat3Val": "iCloud",
    "stat3Lbl": "Synchro SwiftData privée",
    "supportTitle": "Comment pouvons-nous aider ?",
    "supportLead": "Envoyez une question, un bug, une idée ou une demande de confidentialité. Réponse directe par e-mail.",
    "talk": "Écrire au développeur.",
    "supportContact": "Utilisez le formulaire ou écrivez à <a href=\"mailto:hakobghlijyan@gmail.com\" style=\"color:var(--green); text-decoration:underline;\">hakobghlijyan@gmail.com</a>.",
    "supportName": "Nom",
    "supportEmail": "E-mail",
    "supportMessage": "Message",
    "supportSend": "Envoyer →",
    "faqTitle": "Questions fréquentes",
    "privacyEyebrow": "VOTRE VIE PRIVÉE COMPTE",
    "privacyTitle": "Votre vie privée compte",
    "privacyLead": "Dernière mise à jour : décembre 2026 · Native iOS 18+ Architecture",
    "privacyBannerTitle": "Aucune donnée personnelle collectée",
    "privacyBannerText": "Noir Studio n’a ni compte, ni publicité, ni analytique, ni pistage. Vos photos, retouches et profil restent sur votre appareil ou dans votre iCloud.",
    "footerCopy": "© 2026 Hakob Ghlijyan · Noir Studio est conçu avec Apple Core Image et SwiftData.",
    "canvasAboutTitle": "Écosystème Noir Studio",
    "canvasAboutSub": "Architecture native iPhone & iPad · Studio noir et blanc",
    "canvasSupportTitle": "Support et assistance",
    "canvasSupportSub": "Assistance directe · hakobghlijyan@gmail.com",
    "canvasPrivacyTitle": "Confidentialité 100 % locale",
    "canvasPrivacySub": "Aucun pistage · Aucune télémétrie · SwiftData & CloudKit",
    "feat1Title": "Photographiez d’un balayage",
    "feat1Sub": "Dans l’onglet Éditeur, balayez vers la droite ou touchez le bouton de l’appareil photo pour l’ouvrir aussitôt.",
    "feat1Tag": "Camera",
    "feat2Title": "Tout pour votre photo",
    "feat2Sub": "Choisissez une photo, ajoutez un filtre, recadrez, réglez la lumière et signez — le tout dans un seul éditeur.",
    "feat2Tag": "Editor",
    "feat3Title": "Votre photothèque",
    "feat3Sub": "Vos photos enregistrées sont dans Photos et Collections : recherche, regroupement, comparaison des versions et évolution de la photothèque.",
    "feat3Tag": "Library",
    "feat4Title": "Profil et succès",
    "feat4Sub": "Ajoutez votre nom et votre photo, puis gagnez des badges du bronze à l’or en photographiant, retouchant et organisant.",
    "feat4Tag": "Profile",
    "feat5Title": "Gardez tout dans iCloud",
    "feat5Sub": "Choisissez où stocker vos données : sur cet appareil ou dans iCloud, pour retrouver photos et profil sur tous vos appareils.",
    "feat5Tag": "CloudKit",
    "feat6Title": "Gratuit et Pro",
    "feat6Sub": "Commencez gratuitement. Pro débloque tous les filtres, le recadrage, les réglages, le filigrane et iCloud — par abonnement, Lifetime ou packs ponctuels.",
    "feat6Tag": "StoreKit 2",
    "feat7Title": "Réglages et raccourcis",
    "feat7Sub": "Choisissez thème, couleur d’accent et icône. Ajoutez des widgets et des boutons du Centre de contrôle pour ouvrir l’appareil photo ou l’éditeur en un geste.",
    "feat7Tag": "Shortcuts",
    "guide1Title": "Photographiez d’un balayage",
    "guide1Text": "Dans l’onglet Éditeur, balayez vers la droite ou touchez le bouton de l’appareil photo pour l’ouvrir aussitôt.",
    "guide2Title": "Choisissez une photo",
    "guide2Text": "Touchez Ouvrir l’éditeur et choisissez une image de votre photothèque, ou déposez-en une.",
    "guide3Title": "Des filtres d’un balayage",
    "guide3Text": "Parcourez Noir, Mono et d’autres et voyez le résultat en direct sur votre photo.",
    "guide4Title": "Recadrez et retournez",
    "guide4Text": "Choisissez un format, recadrez et retournez avec une molette précise.",
    "guide5Title": "Affinez la lumière",
    "guide5Text": "Réglez la luminosité, le contraste et la saturation avec des curseurs fluides.",
    "guide6Title": "Ajoutez un filigrane",
    "guide6Text": "Ajoutez à votre photo les infos de l’appareil, le lieu ou la signature Noir.",
    "guide7Title": "Enregistrez à votre qualité",
    "guide7Text": "Choisissez la qualité JPEG dans Réglages. Elle s’applique aux nouvelles photos enregistrées ; l’original reste intact.",
    "guide8Title": "Votre photothèque",
    "guide8Text": "Les photos enregistrées sont dans Photos : recherchez, filtrez, groupez et comparez les versions.",
    "guide9Title": "Collections et statistiques",
    "guide9Text": "Albums, tendances et activité montrent comment votre photothèque grandit.",
    "guide10Title": "Votre profil",
    "guide10Text": "Indiquez votre nom, pseudo et photo. La connexion avec Apple est facultative et ne fait que remplir vos informations.",
    "guide11Title": "Gagnez des succès",
    "guide11Text": "Douze badges aux niveaux bronze, argent et or. Touchez un badge pour voir votre progression ; l’or s’accompagne d’un feu d’artifice.",
    "guide12Title": "Gardez tout dans iCloud",
    "guide12Text": "Choisissez où stocker vos données : sur cet appareil ou dans iCloud, pour retrouver photos et profil sur tous vos appareils.",
    "guide13Title": "Gratuit et Pro",
    "guide13Text": "Commencez gratuitement. Pro débloque tous les filtres, le recadrage, les réglages, le filigrane et iCloud — par abonnement, Lifetime ou packs ponctuels.",
    "guide14Title": "Restauration et codes promo",
    "guide14Text": "Dans Réglages, vous pouvez restaurer vos achats, utiliser un code promo App Store et gérer votre abonnement.",
    "guide15Title": "Personnalisez",
    "guide15Text": "Thème clair, sombre ou automatique, votre couleur d’accent et une icône d’app alternative.",
    "guide16Title": "Widgets",
    "guide16Text": "Ajoutez à l’écran d’accueil les widgets Éditeur, Photos récentes, Compteurs et Tendance.",
    "guide17Title": "Centre de contrôle",
    "guide17Text": "Ajoutez les commandes Appareil photo et Éditeur pour ouvrir Noir Studio directement depuis le Centre de contrôle.",
    "guide18Title": "Confidentialité d’abord",
    "guide18Text": "Le traitement se fait sur votre appareil. Gérez les accès dans Réglages, supprimez vos données ou réinitialisez les préférences à tout moment.",
    "faq1q": "Qu’est-ce que Noir Studio ?",
    "faq1a": "Un studio photo pour iPhone et iPad : appareil photo à balayage, filtres en direct, recadrage, outils de lumière et de couleur, filigranes, versions, collections, succès et synchronisation iCloud facultative.",
    "faq2q": "Mes photos sont-elles envoyées vers des serveurs externes ?",
    "faq2a": "Non. Les photos sont traitées sur votre appareil. Si vous activez iCloud, les données vont dans votre iCloud privé (CloudKit), auquel le développeur n’a pas accès.",
    "faq3q": "Faut-il un compte ?",
    "faq3a": "Non. Votre profil n’est qu’un nom et une photo stockés sur votre appareil (et dans votre iCloud si vous synchronisez). La connexion avec Apple est facultative et ne fait que remplir vos informations.",
    "faq4q": "Comment fonctionnent les versions non destructives ?",
    "faq4a": "L’original n’est jamais modifié. Chaque enregistrement crée une nouvelle version avec son filtre, son recadrage, ses réglages et son filigrane ; vous pouvez ouvrir, comparer et partager n’importe laquelle.",
    "faq5q": "Qu’est-ce qui est gratuit, qu’est-ce qui est Pro ?",
    "faq5a": "Gratuit : l’appareil photo, les filtres Original, Noir et Mono, le recadrage et le miroir, Photos, Collections, les widgets, les thèmes et jusqu’à 50 photos enregistrées. Pro : tous les filtres, luminosité, contraste, saturation, filigrane, couleurs d’accent Pro, iCloud et photos illimitées.",
    "faq6q": "Que sont les usages Pro ?",
    "faq6a": "Un pack d’usages Pro permet d’utiliser les filtres et outils Pro sans abonnement : un usage = un filtre ou outil Pro dans une photo enregistrée. Les packs de 25, 50 et 100 n’expirent jamais.",
    "faq7q": "Comment résilier, restaurer ou utiliser un code ?",
    "faq7a": "Résiliez dans Réglages → Compte Apple → Abonnements. Restaurez vos achats et saisissez un code promo App Store dans l’app : Réglages → Achats.",
    "faq8q": "Quels appareils et versions d’iOS sont pris en charge ?",
    "faq8a": "iPhone et iPad avec iOS ou iPadOS 18.0 ou version ultérieure. L’app fonctionne aussi sur Mac avec puce Apple comme app iPad.",
    "faq9q": "Comment demander une fonction ou signaler un bogue ?",
    "faq9a": "Écrivez à hakobghlijyan@gmail.com ou utilisez le formulaire de cette page. Indiquez votre appareil, la version d’iOS et ce qui s’est passé.",
    "policyTitle1": "1. Résumé",
    "policyBody1": "Noir Studio n’a ni compte, ni publicité, ni analyse, ni suivi. Vos photos, retouches et votre profil restent sur votre appareil ou dans votre iCloud.",
    "policyTitle2": "2. Qui sommes-nous",
    "policyBody2": "Noir Studio est créé par Hakob Ghlijyan, développeur indépendant. Contact : hakobghlijyan@gmail.com.",
    "policyTitle3": "3. Ce que l’app stocke",
    "policyBody3": "Sur votre appareil : les photos enregistrées, leurs versions et retouches, votre profil (nom, pseudo, photo, e-mail facultatif de « Se connecter avec Apple »), les succès, les réglages et un cache de l’état des achats dans le Trousseau. Le développeur n’en reçoit rien.",
    "policyTitle4": "4. iCloud",
    "policyBody4": "Si vous choisissez iCloud, ces données se synchronisent via votre base CloudKit privée. Elle est liée à votre compte Apple et inaccessible au développeur.",
    "policyTitle5": "5. Appareil photo et Photos",
    "policyBody5": "L’appareil photo ne sert qu’à prendre les photos que vous décidez de prendre. L’accès à Photos sert à importer les photos choisies et à enregistrer vos retouches. Les deux sont facultatifs et modifiables dans Réglages.",
    "policyTitle6": "6. Position",
    "policyBody6": "Si une photo contient une position, l’app peut l’afficher dans Infos et dans un filigrane. Les noms de lieux sont obtenus via le service de géocodage d’Apple. La position n’est jamais envoyée au développeur.",
    "policyTitle7": "7. Notifications",
    "policyBody7": "L’app peut envoyer un rappel local avant la fin d’un essai gratuit. Il est créé sur votre appareil et se désactive dans Réglages.",
    "policyTitle8": "8. Achats",
    "policyBody8": "Les paiements sont gérés par Apple. L’app sait seulement si vous avez Pro et conserve le solde de vos usages Pro dans le Trousseau de votre appareil.",
    "policyTitle9": "9. Ce que nous ne faisons PAS",
    "policyBody9": "Pas de suivi, pas de publicité, pas d’analyse ni de SDK tiers, pas de vente ni de partage de données, pas de profilage.",
    "policyTitle10": "10. Journaux de diagnostic",
    "policyBody10": "Les journaux restent sur votre appareil et ne contiennent ni données personnelles ni secrets. Rien n’est envoyé.",
    "policyTitle11": "11. Export et suppression",
    "policyBody11": "L’export et le partage conservent les données de vos photos. « Supprimés récemment » garde les photos 3 jours. Dans Réglages, vous pouvez supprimer toutes les données ou réinitialiser les préférences ; dans Profil, réinitialiser votre profil.",
    "policyTitle12": "12. Enfants",
    "policyBody12": "L’app ne collecte sciemment de données auprès de personne, enfants compris.",
    "policyTitle13": "13. Sécurité",
    "policyBody13": "Les données restent dans le bac à sable de l’app, le Trousseau et votre iCloud privé, protégés par la sécurité d’Apple.",
    "policyTitle14": "14. Ce site",
    "policyBody14": "Ce site est statique. Il n’utilise ni cookies de suivi ni analyse.",
    "policyTitle15": "15. Contact",
    "policyBody15": "Questions sur la confidentialité : hakobghlijyan@gmail.com."
  },
  "de": {
    "portfolio": "Portfolio",
    "features": "Funktionen",
    "screens": "Screens",
    "guideLabel": "Überblick",
    "about": "Über",
    "support": "Support",
    "privacy": "Datenschutz",
    "comingSoon": "Demnächst verfügbar",
    "getOnAppStore": "Demnächst im App Store",
    "featuresHeader": "Noir Studio für iPhone & iPad · Core Image & SwiftData",
    "liveTitle": "Demnächst im App Store",
    "liveDesc": "Ein ruhiges Fotostudio für iPhone und iPad: per Wischgeste fotografieren, mit Live-Filtern bearbeiten, jede Version behalten – in deinem eigenen Schwarz-Weiß-Stil.",
    "liveQr": "QR scannen",
    "hoverInspect": "Element zur Vorschau wählen",
    "achTitle": "12 Erfolge · Bronze bis Gold",
    "achSub": "Profil-Abzeichen",
    "screenLabel": "Ansichten & Geräte",
    "screenTitle": "Entdecke Noir Studio auf iPhone und iPad",
    "filterAll": "Alle Geräte",
    "filterDuo": "iPhone Duo",
    "filterIphone": "iPhone 18 Pro Max",
    "filterIpad": "iPad Pro",
    "guideTitle": "Komplette Einführung",
    "guideDesc": "Die vollständige Anleitung aus Einstellungen → Hilfe, Schritt für Schritt.",
    "ideaLabel": "Die Philosophie",
    "storyTitle": "Ruhiger kreativer Fluss. Keine Kompromisse.",
    "storyLead": "Ein schnelles, privates Studio mit Core-Image-Live-Filtern, nicht-destruktiven Versionen und deinem eigenen Wasserzeichen – ohne Konto, Werbung und Tracking.",
    "storyCardTitle": "Über Noir Studio",
    "storyText": "Noir Studio ist ein unabhängiges Fotostudio für iPhone und iPad von Hakob Ghlijyan. Es begann mit einer Idee: ein ruhiger Ort zum Fotografieren, Bearbeiten und Aufbewahren mit starkem Schwarz-Weiß-Charakter.<br><br>Fotografiere per Wischgeste, wende Live-Filter an, schneide zu, passe das Licht an und signiere deine Arbeit. Jedes Sichern ist eine eigene Version, das Original bleibt unberührt. Gesicherte Fotos findest du unter Fotos und Sammlungen, wo Statistiken das Wachstum deiner Mediathek zeigen.<br><br>Dein Profil besteht nur aus Name und Foto, um deine Erfolge zu behalten – es gibt kein Konto. Zwölf Abzeichen von Bronze bis Gold belohnen Fotografieren, Bearbeiten und Ordnen. Die iCloud-Synchronisierung ist optional und nutzt deine private iCloud.<br><br>Starte gratis mit den Filtern Original, Noir und Mono, Zuschnitt und bis zu 50 gesicherten Fotos. Pro schaltet alle Filter und Werkzeuge, Pro-Akzentfarben, iCloud und unbegrenzt Fotos frei – monatlich, jährlich, lebenslang oder mit einem Paket Pro-Nutzungen ohne Abo.",
    "pillar1": "Fotografieren und filtern",
    "pillar2": "Versionieren und behalten",
    "pillar3": "Erfolge und Synchronisierung",
    "archTitle": "Technische Eckpunkte",
    "archSub": "Entwickelt für iOS & iPadOS 18+",
    "arch1": "Core-Image-Filter und eigene Kamera-Pipeline",
    "arch2": "Nicht-destruktive Versionen",
    "arch3": "SwiftData mit privater CloudKit-Datenbank",
    "arch4": "StoreKit 2 (Gratis und Pro), Widgets und Kontrollzentrum",
    "stat1Val": "100 %",
    "stat1Lbl": "nativ, auf dem Gerät",
    "stat2Val": "0",
    "stat2Lbl": "Daten-Tracker",
    "stat3Val": "iCloud",
    "stat3Lbl": "Privater SwiftData Sync",
    "supportTitle": "Wie können wir helfen?",
    "supportLead": "Sende eine Frage, einen Fehlerbericht oder eine Datenschutzanfrage. Wir antworten direkt per E-Mail.",
    "talk": "Mit dem Entwickler sprechen.",
    "supportContact": "Nutze das Formular oder schreibe an <a href=\"mailto:hakobghlijyan@gmail.com\" style=\"color:var(--green); text-decoration:underline;\">hakobghlijyan@gmail.com</a>.",
    "supportName": "Name",
    "supportEmail": "E-Mail",
    "supportMessage": "Nachricht",
    "supportSend": "Nachricht senden →",
    "faqTitle": "Häufig gestellte Fragen",
    "privacyEyebrow": "DEIN DATENSCHUTZ ZÄHLT",
    "privacyTitle": "Dein Datenschutz zählt",
    "privacyLead": "Zuletzt aktualisiert: Dezember 2026 · Native iOS 18+ Architecture",
    "privacyBannerTitle": "Keine Erhebung personenbezogener Daten",
    "privacyBannerText": "Noir Studio hat keine Konten, keine Werbung, keine Analysen und kein Tracking. Deine Fotos, Bearbeitungen und dein Profil bleiben lokal oder in deiner iCloud.",
    "footerCopy": "© 2026 Hakob Ghlijyan · Noir Studio wurde mit Apple Core Image und SwiftData entwickelt.",
    "canvasAboutTitle": "Noir Studio Ökosystem",
    "canvasAboutSub": "Native iPhone & iPad Architektur · Schwarz-Weiß-Studio",
    "canvasSupportTitle": "Support & Anfragen",
    "canvasSupportSub": "Direkte Entwicklerhilfe · hakobghlijyan@gmail.com",
    "canvasPrivacyTitle": "100 % lokaler Datenschutz",
    "canvasPrivacySub": "Kein Tracking · Keine Telemetrie · SwiftData & CloudKit",
    "feat1Title": "Fotografieren per Wischgeste",
    "feat1Sub": "Wische im Tab „Editor“ nach rechts oder tippe auf die Kamera-Taste, um die Kamera sofort zu öffnen.",
    "feat1Tag": "Camera",
    "feat2Title": "Alles für dein Foto",
    "feat2Sub": "Foto wählen, Filter anwenden, zuschneiden, Licht anpassen und signieren – alles in einem Editor.",
    "feat2Tag": "Editor",
    "feat3Title": "Deine Fotomediathek",
    "feat3Sub": "Gespeicherte Fotos findest du unter Fotos und Sammlungen: suchen, gruppieren, Versionen vergleichen und das Wachstum verfolgen.",
    "feat3Tag": "Library",
    "feat4Title": "Profil und Erfolge",
    "feat4Sub": "Füge Namen und Foto hinzu und sammle Abzeichen von Bronze bis Gold beim Fotografieren, Bearbeiten und Ordnen.",
    "feat4Tag": "Profile",
    "feat5Title": "Behalte alles in iCloud",
    "feat5Sub": "Wähle, wo deine Daten liegen: auf diesem Gerät oder in iCloud, damit Fotos und Profil auf allen Geräten verfügbar sind.",
    "feat5Tag": "CloudKit",
    "feat6Title": "Kostenlos und Pro",
    "feat6Sub": "Starte kostenlos. Pro schaltet alle Filter, Zuschnitt, Anpassungen, Wasserzeichen und iCloud frei – per Abo, Lifetime oder Einzelpaketen.",
    "feat6Tag": "StoreKit 2",
    "feat7Title": "Einstellungen und Kurzbefehle",
    "feat7Sub": "Wähle Design, Akzentfarbe und App-Symbol. Mit Widgets und Kontrollzentrum-Tasten öffnest du Kamera oder Editor mit einem Tipp.",
    "feat7Tag": "Shortcuts",
    "guide1Title": "Fotografieren per Wischgeste",
    "guide1Text": "Wische im Tab „Editor“ nach rechts oder tippe auf die Kamera-Taste, um die Kamera sofort zu öffnen.",
    "guide2Title": "Wähle ein beliebiges Foto",
    "guide2Text": "Tippe auf „Editor öffnen“ und wähle ein Bild aus deiner Mediathek – oder ziehe eins hinein.",
    "guide3Title": "Filter mit einer Wischgeste",
    "guide3Text": "Wische durch Noir, Mono und mehr und sieh das Ergebnis live auf deinem Foto.",
    "guide4Title": "Zuschneiden und Spiegeln",
    "guide4Text": "Wähle ein Seitenverhältnis, schneide zu und spiegle mit einem präzisen Drehrad.",
    "guide5Title": "Licht feinjustieren",
    "guide5Text": "Passe Helligkeit, Kontrast und Sättigung mit sanften Reglern an.",
    "guide6Title": "Wasserzeichen hinzufügen",
    "guide6Text": "Versehe dein Foto mit Kameradaten, Ort oder der Noir-Signatur.",
    "guide7Title": "Speichern in deiner Qualität",
    "guide7Text": "Wähle die JPEG-Qualität in den Einstellungen. Sie gilt für neu gespeicherte Fotos; das Original bleibt unverändert.",
    "guide8Title": "Deine Mediathek",
    "guide8Text": "Gesicherte Fotos findest du unter Fotos: suchen, filtern, gruppieren und Versionen vergleichen.",
    "guide9Title": "Sammlungen und Einblicke",
    "guide9Text": "Alben, Trends und Aktivität zeigen, wie deine Mediathek wächst.",
    "guide10Title": "Dein Profil",
    "guide10Text": "Lege Namen, Spitznamen und Foto fest. Die Anmeldung mit Apple ist optional und füllt nur deine Angaben aus.",
    "guide11Title": "Sammle Erfolge",
    "guide11Text": "Zwölf Abzeichen mit Bronze, Silber und Gold. Tippe auf ein Abzeichen, um den Fortschritt zu sehen; Gold kommt mit Feuerwerk.",
    "guide12Title": "Behalte alles in iCloud",
    "guide12Text": "Wähle, wo deine Daten liegen: auf diesem Gerät oder in iCloud, damit Fotos und Profil auf allen Geräten verfügbar sind.",
    "guide13Title": "Kostenlos und Pro",
    "guide13Text": "Starte kostenlos. Pro schaltet alle Filter, Zuschnitt, Anpassungen, Wasserzeichen und iCloud frei – per Abo, Lifetime oder Einzelpaketen.",
    "guide14Title": "Wiederherstellen und Promocodes",
    "guide14Text": "In den Einstellungen kannst du Käufe wiederherstellen, einen App-Store-Code einlösen und dein Abo verwalten.",
    "guide15Title": "Mach es zu deinem",
    "guide15Text": "Helles, dunkles oder automatisches Design, deine Akzentfarbe und ein alternatives App-Symbol.",
    "guide16Title": "Widgets",
    "guide16Text": "Füge dem Home-Bildschirm die Widgets Editor, Letzte Fotos, Zähler und Trend hinzu.",
    "guide17Title": "Kontrollzentrum",
    "guide17Text": "Füge die Steuerelemente Kamera und Editor hinzu, um Noir Studio direkt aus dem Kontrollzentrum zu öffnen.",
    "guide18Title": "Privat von Grund auf",
    "guide18Text": "Die Verarbeitung erfolgt auf deinem Gerät. Verwalte Zugriffe in den Einstellungen und lösche Daten oder setze Einstellungen jederzeit zurück.",
    "faq1q": "Was ist Noir Studio?",
    "faq1a": "Ein Fotostudio für iPhone und iPad: Wisch-Kamera, Live-Filter, Zuschnitt, Licht- und Farbwerkzeuge, Wasserzeichen, Versionen, Sammlungen, Erfolge und optionale iCloud-Synchronisierung.",
    "faq2q": "Werden meine Fotos auf externe Server hochgeladen?",
    "faq2a": "Nein. Fotos werden auf deinem Gerät verarbeitet. Wenn du iCloud aktivierst, gehen Daten in deine private iCloud (CloudKit), auf die der Entwickler keinen Zugriff hat.",
    "faq3q": "Brauche ich ein Konto?",
    "faq3a": "Nein. Dein Profil besteht nur aus Name und Foto auf deinem Gerät (und in deiner iCloud, wenn du synchronisierst). Die Anmeldung mit Apple ist optional und füllt nur deine Angaben aus.",
    "faq4q": "Wie funktionieren nicht-destruktive Versionen?",
    "faq4a": "Das Original wird nie verändert. Jedes Sichern erzeugt eine neue Version mit Filter, Zuschnitt, Anpassungen und Wasserzeichen; jede Version kannst du öffnen, vergleichen und teilen.",
    "faq5q": "Was ist gratis und was Pro?",
    "faq5a": "Gratis: Kamera, Filter Original, Noir und Mono, Zuschneiden und Spiegeln, Fotos, Sammlungen, Widgets, Designs und bis zu 50 gesicherte Fotos. Pro: alle Filter, Helligkeit, Kontrast, Sättigung, Wasserzeichen, Pro-Akzentfarben, iCloud und unbegrenzt Fotos.",
    "faq6q": "Was sind Pro-Nutzungen?",
    "faq6a": "Ein Paket Pro-Nutzungen erlaubt Pro-Filter und -Werkzeuge ohne Abo: eine Nutzung = ein Pro-Filter oder -Werkzeug in einem gesicherten Foto. Pakete mit 25, 50 und 100 verfallen nie.",
    "faq7q": "Wie kündige, stelle ich wieder her oder löse einen Code ein?",
    "faq7a": "Kündigen unter Einstellungen → Apple-Account → Abonnements. Käufe wiederherstellen und App-Store-Angebotscodes einlösen in der App: Einstellungen → Käufe.",
    "faq8q": "Welche Geräte und iOS-Versionen werden unterstützt?",
    "faq8a": "iPhone und iPad mit iOS oder iPadOS 18.0 oder neuer. Die App läuft auch auf Macs mit Apple-Chip als iPad-App.",
    "faq9q": "Wie wünsche ich mir eine Funktion oder melde einen Fehler?",
    "faq9a": "Schreibe an hakobghlijyan@gmail.com oder nutze das Formular auf dieser Seite. Nenne Gerät, iOS-Version und was passiert ist.",
    "policyTitle1": "1. Kurzfassung",
    "policyBody1": "Noir Studio hat keine Konten, keine Werbung, keine Analyse und kein Tracking. Deine Fotos, Bearbeitungen und dein Profil bleiben auf deinem Gerät oder in deiner iCloud.",
    "policyTitle2": "2. Wer wir sind",
    "policyBody2": "Noir Studio stammt von Hakob Ghlijyan, einem unabhängigen Entwickler. Kontakt: hakobghlijyan@gmail.com.",
    "policyTitle3": "3. Was die App speichert",
    "policyBody3": "Auf deinem Gerät: gesicherte Fotos, ihre Versionen und Bearbeitungen, dein Profil (Name, Spitzname, Foto, optionale E-Mail aus „Mit Apple anmelden“), Erfolge, Einstellungen und ein Cache des Kaufstatus im Schlüsselbund. Der Entwickler erhält nichts davon.",
    "policyTitle4": "4. iCloud",
    "policyBody4": "Wenn du iCloud wählst, werden diese Daten über deine private CloudKit-Datenbank synchronisiert. Sie ist an deinen Apple-Account gebunden und für den Entwickler nicht zugänglich.",
    "policyTitle5": "5. Kamera und Fotos",
    "policyBody5": "Die Kamera dient nur dazu, die Fotos aufzunehmen, die du aufnehmen willst. Der Zugriff auf Fotos dient dem Import gewählter Fotos und dem Sichern deiner Bearbeitungen. Beides ist optional und in den Einstellungen änderbar.",
    "policyTitle6": "6. Standort",
    "policyBody6": "Hat ein Foto Standortdaten, kann die App sie in den Infos und in einem Wasserzeichen anzeigen. Ortsnamen werden über Apples Geocoding-Dienst ermittelt. Der Standort wird nie an den Entwickler gesendet.",
    "policyTitle7": "7. Mitteilungen",
    "policyBody7": "Die App kann vor Ende einer Testphase eine lokale Erinnerung senden. Sie entsteht auf deinem Gerät und lässt sich in den Einstellungen abschalten.",
    "policyTitle8": "8. Käufe",
    "policyBody8": "Zahlungen werden von Apple abgewickelt. Die App erfährt nur, ob du Pro hast, und speichert das Guthaben deiner Pro-Nutzungen im Schlüsselbund deines Geräts.",
    "policyTitle9": "9. Was wir NICHT tun",
    "policyBody9": "Kein Tracking, keine Werbung, keine Analyse oder SDKs von Dritten, kein Verkauf und keine Weitergabe von Daten, kein Profiling.",
    "policyTitle10": "10. Diagnoseprotokolle",
    "policyBody10": "Protokolle bleiben auf deinem Gerät und enthalten keine personenbezogenen Daten oder Geheimnisse. Es wird nichts hochgeladen.",
    "policyTitle11": "11. Export und Löschung",
    "policyBody11": "Export und Teilen behalten deine Fotodaten. „Zuletzt gelöscht“ behält Fotos 3 Tage. In den Einstellungen kannst du alle Daten löschen oder Einstellungen zurücksetzen, im Profil dein Profil zurücksetzen.",
    "policyTitle12": "12. Kinder",
    "policyBody12": "Die App erhebt wissentlich keine Daten von irgendjemandem, auch nicht von Kindern.",
    "policyTitle13": "13. Sicherheit",
    "policyBody13": "Daten bleiben in der App-Sandbox, im Schlüsselbund und in deiner privaten iCloud, geschützt durch Apples Sicherheit.",
    "policyTitle14": "14. Diese Website",
    "policyBody14": "Diese Seite ist statisch. Sie nutzt keine Tracking-Cookies und keine Analyse.",
    "policyTitle15": "15. Kontakt",
    "policyBody15": "Fragen zum Datenschutz: hakobghlijyan@gmail.com."
  },
  "es": {
    "portfolio": "Portafolio",
    "features": "Funciones",
    "screens": "Pantallas",
    "guideLabel": "Resumen",
    "about": "Acerca de",
    "support": "Soporte",
    "privacy": "Privacidad",
    "comingSoon": "Próximamente",
    "getOnAppStore": "Próximamente en el App Store",
    "featuresHeader": "Noir Studio para iPhone y iPad · Core Image y SwiftData",
    "liveTitle": "Próximamente en el App Store",
    "liveDesc": "Un estudio fotográfico sereno para iPhone y iPad: dispara con un deslizamiento, edita con filtros en vivo y guarda cada versión, con tu propio estilo en blanco y negro.",
    "liveQr": "Escanear QR",
    "hoverInspect": "Pasa el cursor para ver",
    "achTitle": "12 logros · de Bronce a Oro",
    "achSub": "Insignias de perfil",
    "screenLabel": "Pantallas y dispositivos",
    "screenTitle": "Descubre Noir Studio en iPhone y iPad",
    "filterAll": "Todos",
    "filterDuo": "iPhone Duo",
    "filterIphone": "iPhone 18 Pro Max",
    "filterIpad": "iPad Pro",
    "guideTitle": "Recorrido completo",
    "guideDesc": "La guía completa de Ajustes → Ayuda, paso a paso.",
    "ideaLabel": "La filosofía",
    "storyTitle": "Creación serena. Cero concesiones.",
    "storyLead": "Un estudio rápido y privado con filtros Core Image en vivo, versiones no destructivas y tu propia marca de agua, sin cuenta, sin anuncios y sin rastreo.",
    "storyCardTitle": "Acerca de Noir Studio",
    "storyText": "Noir Studio es un estudio fotográfico independiente para iPhone y iPad, creado por Hakob Ghlijyan. Nació de una idea: un lugar sereno para hacer fotos, editarlas y guardarlas con un fuerte carácter en blanco y negro.<br><br>Dispara con un deslizamiento, aplica filtros en vivo, recorta, ajusta la luz y firma tu trabajo. Cada guardado es una versión independiente, así que el original queda intacto. Las fotos guardadas viven en Fotos y Colecciones, donde las estadísticas muestran cómo crece tu biblioteca.<br><br>Tu perfil es solo un nombre y una foto para conservar tus logros: no hay cuenta. Doce insignias, de bronce a oro, premian disparar, editar y organizar. La sincronización con iCloud es opcional y usa tu iCloud privado.<br><br>Empieza gratis con los filtros Original, Noir y Mono, el recorte y hasta 50 fotos guardadas. Pro desbloquea todos los filtros y herramientas, colores de acento Pro, iCloud y fotos ilimitadas: mensual, anual, de por vida o con un paquete de usos Pro sin suscripción.",
    "pillar1": "Dispara y filtra",
    "pillar2": "Versiona y conserva",
    "pillar3": "Logros y sincronización",
    "archTitle": "Aspectos técnicos",
    "archSub": "Diseñado para iOS y iPadOS 18+",
    "arch1": "Filtros Core Image y canal de cámara propio",
    "arch2": "Versiones no destructivas",
    "arch3": "SwiftData con la base privada de CloudKit",
    "arch4": "StoreKit 2 (Gratis y Pro), widgets y Centro de control",
    "stat1Val": "100 %",
    "stat1Lbl": "nativo, en el dispositivo",
    "stat2Val": "0",
    "stat2Lbl": "rastreadores de datos",
    "stat3Val": "iCloud",
    "stat3Lbl": "Sincronización privada SwiftData",
    "supportTitle": "¿Cómo podemos ayudar?",
    "supportLead": "Envía una pregunta, error, sugerencia o consulta de privacidad. Respondemos por correo.",
    "talk": "Hablar con el desarrollador.",
    "supportContact": "Usa el formulario o escribe a <a href=\"mailto:hakobghlijyan@gmail.com\" style=\"color:var(--green); text-decoration:underline;\">hakobghlijyan@gmail.com</a>.",
    "supportName": "Nombre",
    "supportEmail": "Correo",
    "supportMessage": "Mensaje",
    "supportSend": "Enviar mensaje →",
    "faqTitle": "Preguntas frecuentes",
    "privacyEyebrow": "TU PRIVACIDAD IMPORTA",
    "privacyTitle": "Tu privacidad importa",
    "privacyLead": "Última actualización: diciembre de 2026 · Native iOS 18+ Architecture",
    "privacyBannerTitle": "Cero recopilación de datos personales",
    "privacyBannerText": "Noir Studio no tiene cuentas, anuncios, analíticas ni rastreo. Tus fotos, ediciones y perfil permanecen en tu dispositivo o en tu iCloud.",
    "footerCopy": "© 2026 Hakob Ghlijyan · Noir Studio está hecho con Apple Core Image y SwiftData.",
    "canvasAboutTitle": "Ecosistema Noir Studio",
    "canvasAboutSub": "Arquitectura nativa iPhone & iPad · Estudio en blanco y negro",
    "canvasSupportTitle": "Soporte y consultas",
    "canvasSupportSub": "Asistencia directa · hakobghlijyan@gmail.com",
    "canvasPrivacyTitle": "Privacidad 100 % en el dispositivo",
    "canvasPrivacySub": "Sin rastreo · Sin telemetría · SwiftData y CloudKit",
    "feat1Title": "Dispara con un deslizamiento",
    "feat1Sub": "En la pestaña Editor, desliza a la derecha o toca el botón de cámara para abrirla al instante.",
    "feat1Tag": "Camera",
    "feat2Title": "Todo para tu foto",
    "feat2Sub": "Elige una foto, añade un filtro, recorta, ajusta la luz y firma: todo en un solo editor.",
    "feat2Tag": "Editor",
    "feat3Title": "Tu fototeca",
    "feat3Sub": "Las fotos guardadas están en Fotos y Colecciones: busca, agrupa, compara versiones y mira cómo crece tu fototeca.",
    "feat3Tag": "Library",
    "feat4Title": "Perfil y logros",
    "feat4Sub": "Añade tu nombre y tu foto y reúne insignias de bronce a oro al fotografiar, editar y organizar.",
    "feat4Tag": "Profile",
    "feat5Title": "Guárdalo en iCloud",
    "feat5Sub": "Elige dónde guardar tus datos: en este dispositivo o en iCloud, para tener fotos y perfil en todos tus dispositivos.",
    "feat5Tag": "CloudKit",
    "feat6Title": "Gratis y Pro",
    "feat6Sub": "Empieza gratis. Pro desbloquea todos los filtros, el recorte, los ajustes, la marca de agua e iCloud: con suscripción, Lifetime o packs puntuales.",
    "feat6Tag": "StoreKit 2",
    "feat7Title": "Ajustes y accesos rápidos",
    "feat7Sub": "Elige tema, color de acento e icono. Añade widgets y botones del Centro de control para abrir la cámara o el editor con un toque.",
    "feat7Tag": "Shortcuts",
    "guide1Title": "Dispara con un deslizamiento",
    "guide1Text": "En la pestaña Editor, desliza a la derecha o toca el botón de cámara para abrirla al instante.",
    "guide2Title": "Elige cualquier foto",
    "guide2Text": "Toca Abrir editor y elige una imagen de tu biblioteca, o suelta una.",
    "guide3Title": "Filtros con un deslizamiento",
    "guide3Text": "Desliza por Noir, Mono y más y mira el resultado en vivo sobre tu foto.",
    "guide4Title": "Recorta y voltea",
    "guide4Text": "Elige una proporción, recorta y voltea con un dial preciso.",
    "guide5Title": "Ajusta la luz",
    "guide5Text": "Ajusta brillo, contraste y saturación con controles suaves.",
    "guide6Title": "Añade una marca de agua",
    "guide6Text": "Marca tu foto con datos de la cámara, ubicación o la firma Noir.",
    "guide7Title": "Guarda con tu calidad",
    "guide7Text": "Elige la calidad JPEG en Ajustes. Se aplica a las fotos guardadas a partir de ahora; el original no se toca.",
    "guide8Title": "Tu biblioteca",
    "guide8Text": "Las fotos guardadas están en Fotos: busca, filtra, agrupa y compara versiones.",
    "guide9Title": "Colecciones y estadísticas",
    "guide9Text": "Álbumes, tendencias y actividad muestran cómo crece tu biblioteca.",
    "guide10Title": "Tu perfil",
    "guide10Text": "Indica tu nombre, apodo y foto. Iniciar sesión con Apple es opcional y solo rellena tus datos.",
    "guide11Title": "Colecciona logros",
    "guide11Text": "Doce insignias con niveles bronce, plata y oro. Toca una insignia para ver tu progreso; el oro llega con fuegos artificiales.",
    "guide12Title": "Guárdalo en iCloud",
    "guide12Text": "Elige dónde guardar tus datos: en este dispositivo o en iCloud, para tener fotos y perfil en todos tus dispositivos.",
    "guide13Title": "Gratis y Pro",
    "guide13Text": "Empieza gratis. Pro desbloquea todos los filtros, el recorte, los ajustes, la marca de agua e iCloud: con suscripción, Lifetime o packs puntuales.",
    "guide14Title": "Restaurar y códigos promocionales",
    "guide14Text": "En Ajustes puedes restaurar compras, canjear un código promocional del App Store y gestionar tu suscripción.",
    "guide15Title": "Hazla tuya",
    "guide15Text": "Tema claro, oscuro o automático, tu color de acento y un icono de app alternativo.",
    "guide16Title": "Widgets",
    "guide16Text": "Añade a la pantalla de inicio los widgets Editor, Fotos recientes, Contadores y Tendencia.",
    "guide17Title": "Centro de control",
    "guide17Text": "Añade los controles Cámara y Editor para abrir Noir Studio directamente desde el Centro de control.",
    "guide18Title": "Privado por diseño",
    "guide18Text": "El procesamiento se hace en tu dispositivo. Gestiona los accesos en Ajustes y borra tus datos o restablece las preferencias cuando quieras.",
    "faq1q": "¿Qué es Noir Studio?",
    "faq1a": "Un estudio fotográfico para iPhone y iPad: cámara con deslizamiento, filtros en vivo, recorte, herramientas de luz y color, marcas de agua, versiones, colecciones, logros y sincronización opcional con iCloud.",
    "faq2q": "¿Se suben mis fotos a servidores externos?",
    "faq2a": "No. Las fotos se procesan en tu dispositivo. Si activas iCloud, los datos van a tu iCloud privado (CloudKit), al que el desarrollador no tiene acceso.",
    "faq3q": "¿Necesito una cuenta?",
    "faq3a": "No. Tu perfil es solo un nombre y una foto guardados en tu dispositivo (y en tu iCloud si sincronizas). Iniciar sesión con Apple es opcional y solo rellena tus datos.",
    "faq4q": "¿Cómo funcionan las versiones no destructivas?",
    "faq4a": "El original nunca cambia. Cada guardado crea una versión nueva con su filtro, recorte, ajustes y marca de agua; puedes abrir, comparar y compartir cualquiera.",
    "faq5q": "¿Qué es gratis y qué es Pro?",
    "faq5a": "Gratis: la cámara, los filtros Original, Noir y Mono, recorte y espejo, Fotos, Colecciones, widgets, temas y hasta 50 fotos guardadas. Pro: todos los filtros, brillo, contraste, saturación, marca de agua, colores de acento Pro, iCloud y fotos ilimitadas.",
    "faq6q": "¿Qué son los usos Pro?",
    "faq6a": "Un paquete de usos Pro permite usar filtros y herramientas Pro sin suscripción: un uso = un filtro o herramienta Pro en una foto guardada. Los paquetes de 25, 50 y 100 no caducan.",
    "faq7q": "¿Cómo cancelo, restauro o canjeo un código?",
    "faq7a": "Cancela en Ajustes → Cuenta de Apple → Suscripciones. Restaura compras y canjea códigos de oferta del App Store en la app: Ajustes → Compras.",
    "faq8q": "¿Qué dispositivos y versiones de iOS son compatibles?",
    "faq8a": "iPhone y iPad con iOS o iPadOS 18.0 o posterior. La app también funciona en Mac con chip Apple como app de iPad.",
    "faq9q": "¿Cómo pido una función o informo de un error?",
    "faq9a": "Escribe a hakobghlijyan@gmail.com o usa el formulario de esta página. Indica tu dispositivo, la versión de iOS y qué ocurrió.",
    "policyTitle1": "1. Resumen",
    "policyBody1": "Noir Studio no tiene cuentas, anuncios, analíticas ni rastreo. Tus fotos, ediciones y perfil se quedan en tu dispositivo o en tu iCloud.",
    "policyTitle2": "2. Quiénes somos",
    "policyBody2": "Noir Studio es obra de Hakob Ghlijyan, desarrollador independiente. Contacto: hakobghlijyan@gmail.com.",
    "policyTitle3": "3. Qué guarda la app",
    "policyBody3": "En tu dispositivo: las fotos que guardas, sus versiones y ediciones, tu perfil (nombre, apodo, foto, correo opcional de «Iniciar sesión con Apple»), logros, ajustes y una caché del estado de compras en el llavero. El desarrollador no recibe nada de esto.",
    "policyTitle4": "4. iCloud",
    "policyBody4": "Si eliges iCloud, estos datos se sincronizan mediante tu base de datos privada de CloudKit. Está vinculada a tu cuenta de Apple y el desarrollador no puede acceder a ella.",
    "policyTitle5": "5. Cámara y Fotos",
    "policyBody5": "La cámara solo se usa para hacer las fotos que decides hacer. El acceso a Fotos sirve para importar las fotos que eliges y guardar tus ediciones. Ambos son opcionales y se cambian en Ajustes.",
    "policyTitle6": "6. Ubicación",
    "policyBody6": "Si una foto tiene datos de ubicación, la app puede mostrarlos en Información y en una marca de agua. Los nombres de lugares se obtienen con el servicio de geocodificación de Apple. La ubicación nunca se envía al desarrollador.",
    "policyTitle7": "7. Notificaciones",
    "policyBody7": "La app puede enviar un recordatorio local antes de que termine una prueba gratuita. Se crea en tu dispositivo y se desactiva en Ajustes.",
    "policyTitle8": "8. Compras",
    "policyBody8": "Apple gestiona los pagos. La app solo sabe si tienes Pro y guarda el saldo de tus usos Pro en el llavero de tu dispositivo.",
    "policyTitle9": "9. Lo que NO hacemos",
    "policyBody9": "Sin rastreo, sin publicidad, sin analíticas ni SDK de terceros, sin venta ni cesión de datos, sin perfilado.",
    "policyTitle10": "10. Registros de diagnóstico",
    "policyBody10": "Los registros se quedan en tu dispositivo y no contienen datos personales ni secretos. No se sube nada.",
    "policyTitle11": "11. Exportación y borrado",
    "policyBody11": "Exportar y compartir conservan los datos de tus fotos. «Eliminados recientemente» guarda las fotos 3 días. En Ajustes puedes borrar todos los datos o restablecer preferencias, y en Perfil restablecer tu perfil.",
    "policyTitle12": "12. Menores",
    "policyBody12": "La app no recopila a sabiendas datos de nadie, tampoco de menores.",
    "policyTitle13": "13. Seguridad",
    "policyBody13": "Los datos permanecen en el entorno protegido de la app, el llavero y tu iCloud privado, con la seguridad de Apple.",
    "policyTitle14": "14. Este sitio web",
    "policyBody14": "Este sitio es estático. No usa cookies de rastreo ni analíticas.",
    "policyTitle15": "15. Contacto",
    "policyBody15": "Preguntas sobre privacidad: hakobghlijyan@gmail.com."
  },
  "it": {
    "portfolio": "Portfolio",
    "features": "Funzioni",
    "screens": "Schermate",
    "guideLabel": "Panoramica",
    "about": "Info",
    "support": "Assistenza",
    "privacy": "Privacy",
    "comingSoon": "In arrivo",
    "getOnAppStore": "In arrivo su App Store",
    "featuresHeader": "Noir Studio per iPhone e iPad · Core Image e SwiftData",
    "liveTitle": "In arrivo su App Store",
    "liveDesc": "Uno studio fotografico sereno per iPhone e iPad: scatta con uno swipe, modifica con filtri in tempo reale, conserva ogni versione, nel tuo stile in bianco e nero.",
    "liveQr": "Scansiona QR",
    "hoverInspect": "Passa sopra per ispezionare",
    "achTitle": "12 traguardi · da Bronzo a Oro",
    "achSub": "Badge del profilo",
    "screenLabel": "Schermate e dispositivi",
    "screenTitle": "Scopri Noir Studio su iPhone e iPad",
    "filterAll": "Tutti",
    "filterDuo": "iPhone Duo",
    "filterIphone": "iPhone 18 Pro Max",
    "filterIpad": "iPad Pro",
    "guideTitle": "Tour completo",
    "guideDesc": "La guida completa da Impostazioni → Aiuto, passo dopo passo.",
    "ideaLabel": "La filosofia",
    "storyTitle": "Creatività serena. Zero compromessi.",
    "storyLead": "Uno studio veloce e privato con filtri Core Image in tempo reale, versioni non distruttive e la tua filigrana: niente account, niente pubblicità, niente tracciamento.",
    "storyCardTitle": "Info su Noir Studio",
    "storyText": "Noir Studio è uno studio fotografico indipendente per iPhone e iPad, creato da Hakob Ghlijyan. Nasce da un’idea: un posto sereno dove scattare, modificare e conservare le foto con un forte carattere in bianco e nero.<br><br>Scatta con uno swipe, applica filtri in tempo reale, ritaglia, regola la luce e firma il tuo lavoro. Ogni salvataggio è una versione separata, quindi l’originale resta intatto. Le foto salvate stanno in Foto e Raccolte, dove le statistiche mostrano la crescita della libreria.<br><br>Il profilo è solo un nome e una foto per conservare i traguardi: non esiste un account. Dodici badge, dal bronzo all’oro, premiano scatti, modifiche e ordine. La sincronizzazione iCloud è facoltativa e usa il tuo iCloud privato.<br><br>Inizia gratis con i filtri Original, Noir e Mono, il ritaglio e fino a 50 foto salvate. Pro sblocca tutti i filtri e gli strumenti, i colori di risalto Pro, iCloud e foto illimitate: mensile, annuale, a vita o con un pacchetto di usi Pro senza abbonamento.",
    "pillar1": "Scatta e filtra",
    "pillar2": "Versioni e archivio",
    "pillar3": "Traguardi e sincronizzazione",
    "archTitle": "Aspetti tecnici",
    "archSub": "Progettato per iOS e iPadOS 18+",
    "arch1": "Filtri Core Image e pipeline fotocamera dedicata",
    "arch2": "Versioni non distruttive",
    "arch3": "SwiftData con il database privato CloudKit",
    "arch4": "StoreKit 2 (Gratis e Pro), widget e Centro di Controllo",
    "stat1Val": "100%",
    "stat1Lbl": "nativo, sul dispositivo",
    "stat2Val": "0",
    "stat2Lbl": "tracker di dati",
    "stat3Val": "iCloud",
    "stat3Lbl": "Sincronizzazione SwiftData privata",
    "supportTitle": "Come possiamo aiutarti?",
    "supportLead": "Invia una domanda, segnalazione o richiesta sulla privacy. Rispondiamo via email.",
    "talk": "Parla con lo sviluppatore.",
    "supportContact": "Usa il modulo o scrivi a <a href=\"mailto:hakobghlijyan@gmail.com\" style=\"color:var(--green); text-decoration:underline;\">hakobghlijyan@gmail.com</a>.",
    "supportName": "Nome",
    "supportEmail": "E-mail",
    "supportMessage": "Messaggio",
    "supportSend": "Invia messaggio →",
    "faqTitle": "Domande frequenti",
    "privacyEyebrow": "LA TUA PRIVACY CONTA",
    "privacyTitle": "La tua privacy conta",
    "privacyLead": "Ultimo aggiornamento: dicembre 2026 · Native iOS 18+ Architecture",
    "privacyBannerTitle": "Nessun dato personale raccolto",
    "privacyBannerText": "Noir Studio non ha account, pubblicità, analisi né tracciamento. Foto, modifiche e profilo restano sul dispositivo o nel tuo iCloud.",
    "footerCopy": "© 2026 Hakob Ghlijyan · Noir Studio è realizzata con Apple Core Image e SwiftData.",
    "canvasAboutTitle": "Ecosistema Noir Studio",
    "canvasAboutSub": "Architettura nativa iPhone & iPad · Studio in bianco e nero",
    "canvasSupportTitle": "Supporto e richieste",
    "canvasSupportSub": "Assistenza diretta · hakobghlijyan@gmail.com",
    "canvasPrivacyTitle": "Privacy 100% sul dispositivo",
    "canvasPrivacySub": "Zero tracciamento · Zero telemetria · SwiftData & CloudKit",
    "feat1Title": "Scatta con uno swipe",
    "feat1Sub": "Nella scheda Editor, scorri a destra o tocca il pulsante della fotocamera per aprirla subito.",
    "feat1Tag": "Camera",
    "feat2Title": "Tutto per la tua foto",
    "feat2Sub": "Scegli una foto, aggiungi un filtro, ritaglia, regola la luce e firma: tutto in un unico editor.",
    "feat2Tag": "Editor",
    "feat3Title": "La tua libreria",
    "feat3Sub": "Le foto salvate sono in Foto e Collezioni: cerca, raggruppa, confronta le versioni e guarda come cresce la libreria.",
    "feat3Tag": "Library",
    "feat4Title": "Profilo e traguardi",
    "feat4Sub": "Aggiungi nome e foto e raccogli badge dal bronzo all’oro scattando, modificando e organizzando.",
    "feat4Tag": "Profile",
    "feat5Title": "Tieni tutto in iCloud",
    "feat5Sub": "Scegli dove salvare i dati: su questo dispositivo o in iCloud, per avere foto e profilo su tutti i tuoi dispositivi.",
    "feat5Tag": "CloudKit",
    "feat6Title": "Gratis e Pro",
    "feat6Sub": "Inizia gratis. Pro sblocca tutti i filtri, il ritaglio, le regolazioni, la filigrana e iCloud: con abbonamento, Lifetime o pacchetti singoli.",
    "feat6Tag": "StoreKit 2",
    "feat7Title": "Impostazioni e scorciatoie",
    "feat7Sub": "Scegli tema, colore d’accento e icona. Aggiungi widget e pulsanti del Centro di Controllo per aprire fotocamera o editor con un tocco.",
    "feat7Tag": "Shortcuts",
    "guide1Title": "Scatta con uno swipe",
    "guide1Text": "Nella scheda Editor, scorri a destra o tocca il pulsante della fotocamera per aprirla subito.",
    "guide2Title": "Scegli una foto",
    "guide2Text": "Tocca Apri editor e scegli un’immagine dalla libreria, oppure trascinane una.",
    "guide3Title": "Filtri con uno swipe",
    "guide3Text": "Scorri Noir, Mono e altri e guarda il risultato in tempo reale sulla foto.",
    "guide4Title": "Ritaglia e specchia",
    "guide4Text": "Scegli un rapporto, ritaglia e specchia con una rotella precisa.",
    "guide5Title": "Regola la luce",
    "guide5Text": "Regola luminosità, contrasto e saturazione con cursori fluidi.",
    "guide6Title": "Aggiungi una filigrana",
    "guide6Text": "Aggiungi alla foto dati della fotocamera, posizione o la firma Noir.",
    "guide7Title": "Salva con la tua qualità",
    "guide7Text": "Scegli la qualità JPEG nelle Impostazioni. Vale per le nuove foto salvate; l’originale resta intatto.",
    "guide8Title": "La tua libreria",
    "guide8Text": "Le foto salvate sono in Foto: cerca, filtra, raggruppa e confronta le versioni.",
    "guide9Title": "Raccolte e statistiche",
    "guide9Text": "Album, tendenze e attività mostrano come cresce la tua libreria.",
    "guide10Title": "Il tuo profilo",
    "guide10Text": "Imposta nome, nickname e foto. L’accesso con Apple è facoltativo e compila soltanto i tuoi dati.",
    "guide11Title": "Raccogli traguardi",
    "guide11Text": "Dodici badge con livelli bronzo, argento e oro. Tocca un badge per vedere i progressi; l’oro arriva con i fuochi d’artificio.",
    "guide12Title": "Tieni tutto in iCloud",
    "guide12Text": "Scegli dove salvare i dati: su questo dispositivo o in iCloud, per avere foto e profilo su tutti i tuoi dispositivi.",
    "guide13Title": "Gratis e Pro",
    "guide13Text": "Inizia gratis. Pro sblocca tutti i filtri, il ritaglio, le regolazioni, la filigrana e iCloud: con abbonamento, Lifetime o pacchetti singoli.",
    "guide14Title": "Ripristino e codici promozionali",
    "guide14Text": "Nelle Impostazioni puoi ripristinare gli acquisti, riscattare un codice promozionale App Store e gestire l’abbonamento.",
    "guide15Title": "Rendila tua",
    "guide15Text": "Tema chiaro, scuro o automatico, il tuo colore d’accento e un’icona alternativa.",
    "guide16Title": "Widget",
    "guide16Text": "Aggiungi alla schermata Home i widget Editor, Foto recenti, Contatori e Tendenza.",
    "guide17Title": "Centro di Controllo",
    "guide17Text": "Aggiungi i controlli Fotocamera ed Editor per aprire Noir Studio direttamente dal Centro di Controllo.",
    "guide18Title": "Privacy per impostazione",
    "guide18Text": "L’elaborazione avviene sul tuo dispositivo. Gestisci gli accessi nelle Impostazioni ed elimina i dati o ripristina le preferenze quando vuoi.",
    "faq1q": "Che cos’è Noir Studio?",
    "faq1a": "Uno studio fotografico per iPhone e iPad: fotocamera con swipe, filtri in tempo reale, ritaglio, strumenti di luce e colore, filigrane, versioni, raccolte, traguardi e sincronizzazione iCloud facoltativa.",
    "faq2q": "Le mie foto vengono caricate su server esterni?",
    "faq2a": "No. Le foto sono elaborate sul tuo dispositivo. Se attivi iCloud, i dati vanno nel tuo iCloud privato (CloudKit), a cui lo sviluppatore non ha accesso.",
    "faq3q": "Serve un account?",
    "faq3a": "No. Il profilo è solo un nome e una foto salvati sul dispositivo (e nel tuo iCloud se sincronizzi). L’accesso con Apple è facoltativo e compila soltanto i tuoi dati.",
    "faq4q": "Come funzionano le versioni non distruttive?",
    "faq4a": "L’originale non cambia mai. Ogni salvataggio crea una nuova versione con filtro, ritaglio, regolazioni e filigrana; puoi aprire, confrontare e condividere qualsiasi versione.",
    "faq5q": "Cosa è gratis e cosa è Pro?",
    "faq5a": "Gratis: fotocamera, filtri Original, Noir e Mono, ritaglio e specchio, Foto, Raccolte, widget, temi e fino a 50 foto salvate. Pro: tutti i filtri, luminosità, contrasto, saturazione, filigrana, colori di risalto Pro, iCloud e foto illimitate.",
    "faq6q": "Che cosa sono gli usi Pro?",
    "faq6a": "Un pacchetto di usi Pro permette di usare filtri e strumenti Pro senza abbonamento: un uso = un filtro o strumento Pro in una foto salvata. I pacchetti da 25, 50 e 100 non scadono.",
    "faq7q": "Come annullo, ripristino o riscatto un codice?",
    "faq7a": "Annulla in Impostazioni → Apple Account → Abbonamenti. Ripristina gli acquisti e riscatta i codici promozionali dell’App Store nell’app: Impostazioni → Acquisti.",
    "faq8q": "Quali dispositivi e versioni di iOS sono supportati?",
    "faq8a": "iPhone e iPad con iOS o iPadOS 18.0 o successivo. L’app funziona anche su Mac con chip Apple come app per iPad.",
    "faq9q": "Come richiedo una funzione o segnalo un bug?",
    "faq9a": "Scrivi a hakobghlijyan@gmail.com o usa il modulo in questa pagina. Indica dispositivo, versione di iOS e cosa è successo.",
    "policyTitle1": "1. In breve",
    "policyBody1": "Noir Studio non ha account, pubblicità, analisi né tracciamento. Foto, modifiche e profilo restano sul tuo dispositivo o nel tuo iCloud.",
    "policyTitle2": "2. Chi siamo",
    "policyBody2": "Noir Studio è creato da Hakob Ghlijyan, sviluppatore indipendente. Contatto: hakobghlijyan@gmail.com.",
    "policyTitle3": "3. Cosa conserva l’app",
    "policyBody3": "Sul dispositivo: le foto salvate, versioni e modifiche, il profilo (nome, nickname, foto, e-mail facoltativa da «Accedi con Apple»), i traguardi, le impostazioni e una cache dello stato degli acquisti nel Portachiavi. Lo sviluppatore non riceve nulla di tutto ciò.",
    "policyTitle4": "4. iCloud",
    "policyBody4": "Se scegli iCloud, questi dati si sincronizzano tramite il tuo database CloudKit privato. È legato al tuo Apple Account e non è accessibile allo sviluppatore.",
    "policyTitle5": "5. Fotocamera e Foto",
    "policyBody5": "La fotocamera serve solo a scattare le foto che decidi di scattare. L’accesso a Foto serve a importare le foto scelte e a salvare le modifiche. Entrambi sono facoltativi e modificabili in Impostazioni.",
    "policyTitle6": "6. Posizione",
    "policyBody6": "Se una foto ha dati di posizione, l’app può mostrarli in Info e in una filigrana. I nomi dei luoghi si ottengono tramite il servizio di geocodifica di Apple. La posizione non viene mai inviata allo sviluppatore.",
    "policyTitle7": "7. Notifiche",
    "policyBody7": "L’app può inviare un promemoria locale prima della fine di una prova gratuita. Viene creato sul dispositivo e si disattiva in Impostazioni.",
    "policyTitle8": "8. Acquisti",
    "policyBody8": "I pagamenti sono gestiti da Apple. L’app sa solo se hai Pro e conserva il saldo degli usi Pro nel Portachiavi del dispositivo.",
    "policyTitle9": "9. Cosa NON facciamo",
    "policyBody9": "Nessun tracciamento, nessuna pubblicità, nessuna analisi o SDK di terze parti, nessuna vendita o condivisione di dati, nessuna profilazione.",
    "policyTitle10": "10. Log diagnostici",
    "policyBody10": "I log restano sul dispositivo e non contengono dati personali né segreti. Non viene caricato nulla.",
    "policyTitle11": "11. Esportazione ed eliminazione",
    "policyBody11": "Esporta e condividi mantengono i dati delle foto. «Eliminati di recente» conserva le foto per 3 giorni. In Impostazioni puoi eliminare tutti i dati o reimpostare le preferenze, in Profilo reimpostare il profilo.",
    "policyTitle12": "12. Minori",
    "policyBody12": "L’app non raccoglie consapevolmente dati da nessuno, minori inclusi.",
    "policyTitle13": "13. Sicurezza",
    "policyBody13": "I dati restano nella sandbox dell’app, nel Portachiavi e nel tuo iCloud privato, protetti dalla sicurezza di Apple.",
    "policyTitle14": "14. Questo sito",
    "policyBody14": "Questo sito è statico. Non usa cookie di tracciamento né analisi.",
    "policyTitle15": "15. Contatti",
    "policyBody15": "Domande sulla privacy: hakobghlijyan@gmail.com."
  }
};

// =========================================================================
// APPLY LANGUAGE
// =========================================================================
function applyLanguage(code) {
  const t = dictionaries[code] || dictionaries.en;
  document.documentElement.lang = code;
  document.querySelectorAll('[data-i18n]').forEach(el => {
    const val = t[el.dataset.i18n];
    if (val != null) el.innerHTML = val;
  });
  try {
    localStorage.setItem('noirstudio-language', code);
  } catch (e) {}
  document.querySelectorAll('.lang-label').forEach(lbl => {
    lbl.textContent = code.toUpperCase();
  });
  document.querySelectorAll('.lang-menu button').forEach(btn => {
    btn.style.fontWeight = btn.dataset.val === code ? '700' : 'normal';
  });
}

let savedLang = 'en';
try {
  savedLang = localStorage.getItem('noirstudio-language') || 'en';
} catch (e) {}
if (!dictionaries[savedLang]) savedLang = 'en';
applyLanguage(savedLang);

// =========================================================================
// LANGUAGE SWITCHER DROPDOWNS
// =========================================================================
document.addEventListener('click', function(e) {
  const btn = e.target.closest('.lang-btn');
  if (btn) {
    e.stopPropagation();
    const menu = btn.closest('.custom-lang').querySelector('.lang-menu');
    const isOpen = menu.classList.contains('show');
    document.querySelectorAll('.lang-menu').forEach(m => m.classList.remove('show'));
    if (!isOpen) menu.classList.add('show');
    return;
  }

  const menuBtn = e.target.closest('.lang-menu button');
  if (menuBtn) {
    const code = menuBtn.dataset.val;
    if (code) applyLanguage(code);
    document.querySelectorAll('.lang-menu').forEach(m => m.classList.remove('show'));
    return;
  }

  document.querySelectorAll('.lang-menu').forEach(m => m.classList.remove('show'));
});

// =========================================================================
// MARK: - SPLIT SCREEN PANEL SYSTEM & CANVAS CONTROLLER
// =========================================================================
let currentPanel = 'features';
let currentSlide = null;

function switchPanel(target) {
  if (!target) return;
  currentPanel = target;
  currentSlide = null;

  document.querySelectorAll('[data-nav]').forEach(link => {
    link.classList.toggle('nav-active', link.dataset.nav === target);
  });

  document.querySelectorAll('.panel').forEach(panel => {
    const isActive = panel.id === 'panel-' + target;
    panel.classList.toggle('panel-active', isActive);
    if (isActive) panel.scrollTop = 0;
  });

  const canvasImages = document.querySelectorAll('.canvas-image');
  const canvasContexts = document.querySelectorAll('.canvas-context');
  const placeholder = document.getElementById('placeholder');

  canvasImages.forEach(img => img.classList.remove('visible'));
  canvasContexts.forEach(ctx => ctx.classList.remove('visible'));

  const matchingContext = document.querySelector(`.canvas-context[data-context="${target}"]`);
  if (matchingContext) {
    if (placeholder) placeholder.classList.add('hidden');
    matchingContext.classList.add('visible');
  } else {
    if (placeholder) placeholder.classList.remove('hidden');
  }

  if (target === 'guide') {
    const firstStep = document.querySelector('#panel-guide .guide-step-card');
    if (firstStep) firstStep.click();
  }

  if (history.replaceState) {
    history.replaceState(null, '', '#' + target);
  } else {
    window.location.hash = '#' + target;
  }
}

// MARK: - Mobile Menu / Мобильное бургер-меню
const mobileNav = document.getElementById('mobileNav');
const burger    = document.getElementById('navBurger');
const navClose  = document.getElementById('navClose');

function setMenu(open) {
  if (!mobileNav) return;
  mobileNav.classList.toggle('open', open);
  document.body.classList.toggle('menu-open', open);
  if (burger) burger.setAttribute('aria-expanded', String(open));
}

if (burger)   burger.addEventListener('click', () => setMenu(true));
if (navClose) navClose.addEventListener('click', () => setMenu(false));
document.addEventListener('keydown', (e) => { if (e.key === 'Escape') setMenu(false); });
window.addEventListener('resize', () => { if (window.innerWidth > 1100) setMenu(false); }, { passive: true });

document.addEventListener('click', (e) => {
  const navLink = e.target.closest('[data-nav]');
  if (navLink) {
    e.preventDefault();
    const target = navLink.dataset.nav;
    switchPanel(target);
    setMenu(false);
  }
});

// Interactive preview hover / click sync for Canvas Side
function setupInteractivePreview() {
  const interactiveItems = document.querySelectorAll('.interactive-item, .guide-step-card');
  const slides = document.querySelectorAll('.canvas-image');
  const placeholder = document.getElementById('placeholder');

  interactiveItems.forEach(item => {
    const showSlide = () => {
      const slideKey = item.dataset.slide;
      if (!slideKey || slideKey === currentSlide) return;
      currentSlide = slideKey;

      if (placeholder) placeholder.classList.add('hidden');
      document.querySelectorAll('.canvas-context').forEach(c => c.classList.remove('visible'));
      slides.forEach(s => {
        s.classList.toggle('visible', s.dataset.slide === slideKey);
      });

      interactiveItems.forEach(i => {
        if (i.dataset.slide === slideKey) {
          i.classList.add('active');
        } else if (i.closest('.panel-active')) {
          i.classList.remove('active');
        }
      });
    };

    item.addEventListener('mouseenter', showSlide);
    item.addEventListener('click', showSlide);
  });

  const panelFeatures = document.querySelector('#panel-features');
  if (panelFeatures) {
    panelFeatures.addEventListener('mouseleave', () => {
      if (currentPanel !== 'features') return;
      currentSlide = null;
      document.querySelectorAll('#panel-features .interactive-item').forEach(i => i.classList.remove('active'));
      document.querySelectorAll('.canvas-image').forEach(s => s.classList.remove('visible'));
      if (placeholder) placeholder.classList.remove('hidden');
    });
  }

  const panelScreens = document.querySelector('#panel-screens');
  if (panelScreens) {
    panelScreens.addEventListener('mouseleave', () => {
      if (currentPanel !== 'screens') return;
      currentSlide = null;
      document.querySelectorAll('#panel-screens .interactive-item').forEach(i => i.classList.remove('active'));
      document.querySelectorAll('.canvas-image').forEach(s => s.classList.remove('visible'));
      if (placeholder) placeholder.classList.remove('hidden');
    });
  }
}

// Sticky Screens Model Filter
function setupModelFilter() {
  const filterBtns = document.querySelectorAll('.filter-pill');
  const screenItems = document.querySelectorAll('#panel-screens .interactive-item');

  filterBtns.forEach(btn => {
    btn.addEventListener('click', () => {
      const model = btn.dataset.filter;
      filterBtns.forEach(b => b.classList.toggle('active', b === btn));

      let firstVisible = null;
      screenItems.forEach(item => {
        const match = (model === 'all' || item.dataset.model === model);
        if (match) {
          item.style.display = 'block';
          if (!firstVisible) firstVisible = item;
        } else {
          item.style.display = 'none';
        }
      });

      if (firstVisible) {
        firstVisible.click();
      }
    });
  });
}

// Initial hash routing & DOM setup
document.addEventListener('DOMContentLoaded', () => {
  setupInteractivePreview();
  setupModelFilter();

  function routeFromHash() {
    const hash = window.location.hash.replace('#', '').toLowerCase();
    const validPanels = ['features', 'screens', 'guide', 'about', 'support', 'privacy'];
    if (validPanels.includes(hash)) {
      switchPanel(hash);
    } else if (hash === 'overview') {
      switchPanel('guide');
    } else if (hash === 'story') {
      switchPanel('about');
    } else {
      switchPanel('features');
    }
  }

  routeFromHash();
  window.addEventListener('hashchange', routeFromHash);

  requestAnimationFrame(() => {
    requestAnimationFrame(() => {
      document.body.classList.remove('preload');
    });
  });
});
