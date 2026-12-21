# Тексты сайта Noir Studio / Noir Studio website texts

> Структура — как у сайта Filter Studio (`https://hakobghlijyan.github.io/FilterStudio/`): hero → Features → Screens → Overview → Philosophy → About → Support → Privacy → footer. Адрес сайта Noir: `https://hakobghlijyan.github.io/NoirStudio/`.
> **Overview** (полный тур) и **короткий тур** берутся из `Docs/ONBOARDING_TEXTS.md` / `Docs/APP_TEXTS_ALL.csv` (18 + 7 страниц, 6 языков) — здесь не дублируются.
> Те же данные в машинном виде: `site/texts.json`. Генерируется `Tools/build_release_docs.py`.

## English (U.S.) (`en`)

**Nav:** Features · Screens · Overview · About · Support · Privacy  
**Badge:** Now available on the App Store  
**Tagline:** A calm photo studio for iPhone and iPad: shoot with a swipe, edit with live filters, keep every version — in your own black-and-white style.

### Features — Everything for your photo

1. **Shoot with a Swipe** _(Camera)_ — Swipe right on the Editor tab and the camera opens at once. Shots go straight into your library.
2. **Filters with Live Preview** _(Core Image)_ — Noir, Mono, Sepia, Chrome, Vivid and more — see the result on your photo while you swipe.
3. **Crop, Rotate & Mirror** _(Precision)_ — Aspect ratios from 1:1 to 16:9, a precise dial, rotate and mirror horizontally or vertically.
4. **Light, Colour & Watermark** _(Tune)_ — Brightness, contrast and saturation, plus a watermark with camera info, location or your signature.
5. **Every Edit is a Version** _(Versions)_ — The original is never touched. Every save is a new version you can open, compare and share.
6. **Photos & Collections** _(Library)_ — Search, group and favourite. Albums and insights show how your library grows, day by day.
7. **Profile & Achievements** _(12 badges)_ — Add your name and photo and collect badges from Bronze to Gold as you shoot, edit and organise.
8. **Sync with your iCloud** _(CloudKit)_ — Optional. Your photos and profile on all your devices through your own private iCloud.
9. **Widgets & Control Center** _(Shortcuts)_ — Home Screen widgets and Control Center buttons open the camera or the editor in one tap.
10. **Make It Yours** _(Themes)_ — Light, dark or automatic theme, your accent colour and alternate app icons.

### Screens — Explore Noir Studio across iPhone & iPad
Вкладки: All · Cover · Duo · iPhone · iPad · Videos

### Overview — Complete Onboarding Tour
The full guide from Settings → Help, step by step.

### Philosophy — Calm creative flow. Zero compromise.
A fast, private studio with live Core Image filters, non-destructive versions and your own watermark — no account, no ads, no tracking.

- **Shoot & Filter** — Camera, filters, crop and light in one calm editor.
- **Version & Keep** — Every edit is a version; nothing is overwritten.
- **Achieve & Sync** — Badges for your progress and optional private iCloud sync.

**Architecture Highlights:** Core Image filters and a custom camera pipeline; Non-destructive versions; SwiftData with CloudKit private database; StoreKit 2 with Free and Pro, widgets and Control Center
**Stats:** 100% On-Device Native · 0 Data Trackers

### About — About Noir Studio

Noir Studio is an independent photo studio for iPhone and iPad, made by Hakob Ghlijyan. It started with one idea: a calm place to shoot, edit and keep photos with a strong black-and-white look.

Shoot with a swipe, apply live filters, crop, tune the light and sign your work. Every save is a separate version, so the original stays untouched. Saved photos live in Photos and Collections, where insights show how your library grows.

Your profile is only a name and a photo to keep your achievements — there is no account. Twelve badges, from Bronze to Gold, reward shooting, editing and organising. Sync through iCloud is optional and uses your own private iCloud.

Start free with the Original, Noir and Mono filters, crop and up to 50 saved photos. Pro unlocks every filter and tool, Pro accent colours, iCloud sync and unlimited photos — monthly, yearly, lifetime, or a pack of Pro uses with no subscription.

### Support — How can we help?
Форма: Name / Email / Message / кнопка «Send Message →»; e-mail: hakobghlijyan@gmail.com

**FAQ**

1. **What is Noir Studio?** A photo studio for iPhone and iPad: a swipe-to-open camera, live filters, crop, light and colour tools, watermarks, versions, collections, achievements and optional iCloud sync.
2. **Are my photos ever uploaded to external servers?** No. Photos are processed on your device. If you turn on iCloud sync, data goes to your own private iCloud (CloudKit), which the developer cannot access.
3. **Do I need an account?** No. Your profile is just a name and a photo kept on your device (and in your iCloud if you sync). Signing in with Apple is optional and only fills in your details.
4. **How does non-destructive versioning work?** The original is never changed. Each save creates a new version with its filter, crop, adjustments and watermark; you can open, compare and share any version.
5. **What is free and what is Pro?** Free: the camera, Original, Noir and Mono filters, crop and flip, Photos, Collections, widgets, themes and up to 50 saved photos. Pro: every filter, brightness, contrast, saturation, watermark, Pro accent colours, iCloud sync and unlimited photos.
6. **What are Pro uses?** A pack of Pro uses lets you use Pro filters and tools without a subscription: one use is one Pro filter or tool in a saved photo. Packs of 25, 50 and 100 never expire.
7. **How do I cancel, restore or redeem a code?** Cancel in Settings → Apple Account → Subscriptions. Restore purchases and redeem App Store offer codes in the app: Settings → Purchases.
8. **Which devices and iOS versions are supported?** iPhone and iPad with iOS or iPadOS 18.0 or later. The app also runs on Mac with Apple silicon as an iPad app.
9. **How do I request a feature or report a bug?** Write to hakobghlijyan@gmail.com or use the form on this page. Tell us your device, iOS version and what happened.

### Privacy — Your privacy matters
_Last updated: December 2026_ · **Zero Personal Data Collection**

**1. Summary.** Noir Studio has no accounts, no ads, no analytics and no tracking. Your photos, edits and profile stay on your device or in your own iCloud.

**2. Who We Are.** Noir Studio is made by Hakob Ghlijyan, an independent developer. Contact: hakobghlijyan@gmail.com.

**3. What the App Stores.** On your device: photos you save, their versions and edits, your profile (name, nickname, photo, optional e-mail from Sign in with Apple), achievements, settings and a purchase-status cache in the Keychain. The developer receives none of it.

**4. iCloud.** If you choose iCloud, this data syncs through your private CloudKit database. It is tied to your Apple Account and is not accessible to the developer.

**5. Camera and Photos.** The camera is used only to take the photos you choose to take. Photos access is used to import the photos you pick and to save your edits. Both are optional and can be changed in Settings.

**6. Location.** If a photo has location data, the app can show it in Info and in a watermark. Place names are looked up through Apple’s geocoding service. Location is never sent to the developer.

**7. Notifications.** The app can send one local reminder before a free trial ends. It is created on your device and can be turned off in Settings.

**8. Purchases.** Payments are handled by Apple. The app only learns whether you have Pro and keeps the balance of your Pro uses in the Keychain on your device.

**9. What We Do NOT Do.** No tracking, no advertising, no third-party analytics or SDKs, no selling or sharing of data, no profiling.

**10. Diagnostic Logs.** Logs stay on your device and contain no personal data or secrets. Nothing is uploaded.

**11. Data Export and Deletion.** Export and share keep your photo data. Recently Deleted keeps removed photos for 3 days. In Settings you can delete all data or reset preferences, and in Profile you can reset your profile.

**12. Children.** The app does not knowingly collect data from anyone, including children.

**13. Security.** Data stays in the app sandbox, the Keychain and your private iCloud, protected by Apple’s security.

**14. This Website.** This site is static. It has no tracking cookies and no analytics.

**15. Contact.** Questions about privacy: hakobghlijyan@gmail.com.

**Footer:** © 2026 Hakob Ghlijyan · Noir Studio is built with Apple Core Image & SwiftData.

---

## Русский (`ru`)

**Nav:** Возможности · Экраны · Обзор · О приложении · Поддержка · Конфиденциальность  
**Badge:** Уже в App Store  
**Tagline:** Спокойная фотостудия для iPhone и iPad: снимайте свайпом, правьте с живыми фильтрами, храните каждую версию — в своём чёрно-белом стиле.

### Features — Всё для вашего снимка

1. **Съёмка свайпом** _(Камера)_ — Смахните вправо на вкладке «Редактор» — камера откроется сразу. Снимки попадают прямо в библиотеку.
2. **Фильтры с живым просмотром** _(Core Image)_ — Noir, Mono, Sepia, Chrome, Vivid и другие — результат виден на вашем фото, пока вы листаете.
3. **Обрезка, поворот и зеркало** _(Точность)_ — Пропорции от 1:1 до 16:9, точный диск, поворот и зеркало по горизонтали и вертикали.
4. **Свет, цвет и водяной знак** _(Настройка)_ — Яркость, контраст и насыщенность, а ещё водяной знак: данные камеры, геопозиция или ваша подпись.
5. **Каждая правка — версия** _(Версии)_ — Оригинал не меняется. Каждое сохранение — новая версия: её можно открыть, сравнить и отправить.
6. **Фото и коллекции** _(Библиотека)_ — Поиск, группировка, избранное. Альбомы и статистика показывают, как растёт ваша библиотека по дням.
7. **Профиль и достижения** _(12 значков)_ — Добавьте имя и фото и собирайте значки от бронзы до золота — за съёмку, правку и порядок.
8. **Синхронизация с iCloud** _(CloudKit)_ — По желанию. Ваши фото и профиль на всех устройствах через ваш личный iCloud.
9. **Виджеты и Пункт управления** _(Быстрый доступ)_ — Виджеты на экране «Домой» и кнопки Пункта управления открывают камеру или редактор одним касанием.
10. **Сделайте по-своему** _(Темы)_ — Светлая, тёмная или автоматическая тема, ваш акцентный цвет и альтернативные иконки.

### Screens — Noir Studio на iPhone и iPad
Вкладки: Все · Обложка · Duo · iPhone · iPad · Видео

### Overview — Полный тур по приложению
Полный гайд из «Настройки → Справка», шаг за шагом.

### Philosophy — Спокойное творчество. Без компромиссов.
Быстрая и приватная студия: живые фильтры Core Image, версии без потерь и ваш водяной знак — без аккаунта, рекламы и слежки.

- **Снимайте и фильтруйте** — Камера, фильтры, обрезка и свет в одном спокойном редакторе.
- **Версии и порядок** — Каждая правка — версия; ничего не перезаписывается.
- **Достижения и синхронизация** — Значки за прогресс и по желанию приватный iCloud.

**Технологии:** Фильтры Core Image и собственный конвейер камеры; Версии без потерь; SwiftData и приватная база CloudKit; StoreKit 2 (Free и Pro), виджеты и Пункт управления
**Stats:** 100% нативно, на устройстве · 0 трекеров данных

### About — О Noir Studio

Noir Studio — независимая фотостудия для iPhone и iPad от Hakob Ghlijyan. Всё началось с одной идеи: спокойное место, где можно снимать, править и хранить фото с выразительным чёрно-белым характером.

Снимайте свайпом, применяйте живые фильтры, кадрируйте, настраивайте свет и подписывайте работы. Каждое сохранение — отдельная версия, оригинал остаётся нетронутым. Сохранённые фото живут во вкладках «Фото» и «Коллекции», где статистика показывает рост библиотеки.

Профиль — это только имя и фото для ваших достижений; аккаунта нет. Двенадцать значков от бронзы до золота отмечают съёмку, правку и порядок. Синхронизация через iCloud необязательна и использует ваш личный iCloud.

Начните бесплатно: фильтры Original, Noir и Mono, обрезка и до 50 сохранённых фото. Pro открывает все фильтры и инструменты, Pro-цвета, iCloud и безлимит фото — на месяц, год, навсегда или набором Pro-использований без подписки.

### Support — Чем помочь?
Форма: Имя / E-mail / Сообщение / кнопка «Отправить →»; e-mail: hakobghlijyan@gmail.com

**FAQ**

1. **Что такое Noir Studio?** Фотостудия для iPhone и iPad: камера со свайпом, живые фильтры, обрезка, свет и цвет, водяные знаки, версии, коллекции, достижения и необязательная синхронизация iCloud.
2. **Загружаются ли мои фото на внешние серверы?** Нет. Фото обрабатываются на вашем устройстве. Если включить iCloud, данные попадут в ваш личный iCloud (CloudKit), к которому у разработчика нет доступа.
3. **Нужен ли аккаунт?** Нет. Профиль — это только имя и фото на вашем устройстве (и в вашем iCloud, если включена синхронизация). Вход через Apple необязателен и лишь заполняет ваши данные.
4. **Как работают версии без потерь?** Оригинал никогда не меняется. Каждое сохранение создаёт новую версию с фильтром, обрезкой, настройками и водяным знаком; любую версию можно открыть, сравнить и отправить.
5. **Что бесплатно, а что Pro?** Бесплатно: камера, фильтры Original, Noir и Mono, обрезка и зеркало, «Фото», «Коллекции», виджеты, темы и до 50 сохранённых фото. Pro: все фильтры, яркость, контраст, насыщенность, водяной знак, Pro-цвета, iCloud и безлимит фото.
6. **Что такое Pro-использования?** Набор Pro-использований позволяет пользоваться Pro-фильтрами и инструментами без подписки: одно использование — один Pro-фильтр или инструмент в сохранённом фото. Наборы по 25, 50 и 100 не сгорают.
7. **Как отменить подписку, восстановить покупки или ввести код?** Отмена — в «Настройки → Apple Account → Подписки». Восстановление покупок и ввод промокода App Store — в приложении: «Настройки → Покупки».
8. **Какие устройства и версии iOS поддерживаются?** iPhone и iPad с iOS или iPadOS 18.0 и новее. На Mac с чипом Apple приложение работает как приложение для iPad.
9. **Как предложить функцию или сообщить об ошибке?** Напишите на hakobghlijyan@gmail.com или используйте форму на этой странице. Укажите устройство, версию iOS и что произошло.

### Privacy — Ваша конфиденциальность важна
_Обновлено: декабрь 2026_ · **Никаких персональных данных**

**1. Кратко.** В Noir Studio нет аккаунтов, рекламы, аналитики и слежки. Ваши фото, правки и профиль остаются на устройстве или в вашем iCloud.

**2. Кто мы.** Noir Studio создал независимый разработчик Hakob Ghlijyan. Контакт: hakobghlijyan@gmail.com.

**3. Что хранит приложение.** На вашем устройстве: сохранённые фото, их версии и правки, профиль (имя, ник, фото, необязательный e-mail из «Входа через Apple»), достижения, настройки и кэш статуса покупок в Связке ключей. Разработчик ничего из этого не получает.

**4. iCloud.** Если вы выберете iCloud, эти данные синхронизируются через вашу приватную базу CloudKit. Она связана с вашим Apple Account и недоступна разработчику.

**5. Камера и «Фото».** Камера используется только для снимков, которые вы делаете. Доступ к «Фото» нужен, чтобы импортировать выбранные снимки и сохранять правки. Оба разрешения необязательны и меняются в «Настройках».

**6. Геопозиция.** Если у фото есть геоданные, приложение может показать их в «Информации» и в водяном знаке. Названия мест определяются через сервис геокодирования Apple. Геопозиция никогда не отправляется разработчику.

**7. Уведомления.** Приложение может прислать одно локальное напоминание до конца пробного периода. Оно создаётся на устройстве и отключается в «Настройках».

**8. Покупки.** Оплату обрабатывает Apple. Приложение узнаёт только, есть ли у вас Pro, и хранит баланс Pro-использований в Связке ключей на вашем устройстве.

**9. Чего мы НЕ делаем.** Никакой слежки и рекламы, сторонней аналитики и SDK, продажи или передачи данных, профилирования.

**10. Диагностические журналы.** Журналы остаются на устройстве, не содержат персональных данных и секретов. Ничего не выгружается.

**11. Экспорт и удаление данных.** Экспорт и «Поделиться» сохраняют данные фото. «Недавно удалённые» хранят удалённые фото 3 дня. В «Настройках» можно удалить все данные или сбросить предпочтения, а в «Профиле» — сбросить профиль.

**12. Дети.** Приложение не собирает данные ни у кого, включая детей.

**13. Безопасность.** Данные остаются в песочнице приложения, Связке ключей и вашем приватном iCloud под защитой Apple.

**14. Этот сайт.** Сайт статичен: без трекинговых cookie и аналитики.

**15. Контакты.** Вопросы о конфиденциальности: hakobghlijyan@gmail.com.

**Footer:** © 2026 Hakob Ghlijyan · Noir Studio создана на Apple Core Image и SwiftData.

---

## Français (`fr`)

**Nav:** Fonctions · Écrans · Aperçu · À propos · Assistance · Confidentialité  
**Badge:** Disponible sur l’App Store  
**Tagline:** Un studio photo serein pour iPhone et iPad : photographiez d’un balayage, retouchez avec des filtres en direct, gardez chaque version — dans votre style noir et blanc.

### Features — Tout pour votre photo

1. **Photographiez d’un balayage** _(Appareil photo)_ — Balayez vers la droite dans l’onglet Éditeur : l’appareil photo s’ouvre aussitôt. Les photos arrivent directement dans votre photothèque.
2. **Filtres avec aperçu en direct** _(Core Image)_ — Noir, Mono, Sepia, Chrome, Vivid et d’autres — le résultat s’affiche sur votre photo pendant que vous faites défiler.
3. **Recadrer, pivoter, miroir** _(Précision)_ — Formats de 1:1 à 16:9, cadran précis, rotation et miroir horizontal ou vertical.
4. **Lumière, couleur et filigrane** _(Réglages)_ — Luminosité, contraste et saturation, plus un filigrane avec infos de l’appareil, position ou votre signature.
5. **Chaque retouche est une version** _(Versions)_ — L’original n’est jamais modifié. Chaque enregistrement crée une version à ouvrir, comparer et partager.
6. **Photos et collections** _(Photothèque)_ — Recherche, regroupement, favoris. Albums et statistiques montrent comment votre photothèque grandit, jour après jour.
7. **Profil et succès** _(12 badges)_ — Ajoutez votre nom et votre photo et gagnez des badges du bronze à l’or en photographiant, retouchant et organisant.
8. **Synchronisation iCloud** _(CloudKit)_ — Facultatif. Vos photos et votre profil sur tous vos appareils via votre iCloud privé.
9. **Widgets et Centre de contrôle** _(Raccourcis)_ — Des widgets et des boutons du Centre de contrôle ouvrent l’appareil photo ou l’éditeur d’un geste.
10. **Faites-le vôtre** _(Thèmes)_ — Thème clair, sombre ou automatique, couleur d’accent et icônes alternatives.

### Screens — Découvrez Noir Studio sur iPhone et iPad
Вкладки: Tout · Couverture · Duo · iPhone · iPad · Vidéos

### Overview — Visite guidée complète
Le guide complet de Réglages → Aide, étape par étape.

### Philosophy — Une création sereine. Zéro compromis.
Un studio rapide et privé avec des filtres Core Image en direct, des versions non destructives et votre propre filigrane — sans compte, sans publicité, sans suivi.

- **Photographier et filtrer** — Appareil photo, filtres, recadrage et lumière dans un seul éditeur.
- **Versions et conservation** — Chaque retouche est une version ; rien n’est écrasé.
- **Succès et synchronisation** — Des badges pour votre progression et un iCloud privé facultatif.

**Points techniques:** Filtres Core Image et pipeline caméra personnalisé; Versions non destructives; SwiftData avec la base privée CloudKit; StoreKit 2 (Gratuit et Pro), widgets et Centre de contrôle
**Stats:** 100 % natif, sur l’appareil · 0 traceur de données

### About — À propos de Noir Studio

Noir Studio est un studio photo indépendant pour iPhone et iPad, créé par Hakob Ghlijyan. Tout part d’une idée : un lieu serein pour photographier, retoucher et garder ses photos avec un fort caractère noir et blanc.

Photographiez d’un balayage, appliquez des filtres en direct, recadrez, réglez la lumière et signez vos images. Chaque enregistrement est une version distincte : l’original reste intact. Les photos enregistrées se trouvent dans Photos et Collections, où les statistiques montrent la croissance de votre photothèque.

Votre profil n’est qu’un nom et une photo pour conserver vos succès — il n’y a pas de compte. Douze badges, du bronze à l’or, récompensent la prise de vue, la retouche et l’organisation. La synchronisation iCloud est facultative et utilise votre iCloud privé.

Commencez gratuitement avec les filtres Original, Noir et Mono, le recadrage et jusqu’à 50 photos enregistrées. Pro débloque tous les filtres et outils, les couleurs d’accent Pro, iCloud et un nombre de photos illimité — au mois, à l’année, à vie, ou avec un pack d’usages Pro sans abonnement.

### Support — Comment pouvons-nous aider ?
Форма: Nom / E-mail / Message / кнопка «Envoyer →»; e-mail: hakobghlijyan@gmail.com

**FAQ**

1. **Qu’est-ce que Noir Studio ?** Un studio photo pour iPhone et iPad : appareil photo à balayage, filtres en direct, recadrage, outils de lumière et de couleur, filigranes, versions, collections, succès et synchronisation iCloud facultative.
2. **Mes photos sont-elles envoyées vers des serveurs externes ?** Non. Les photos sont traitées sur votre appareil. Si vous activez iCloud, les données vont dans votre iCloud privé (CloudKit), auquel le développeur n’a pas accès.
3. **Faut-il un compte ?** Non. Votre profil n’est qu’un nom et une photo stockés sur votre appareil (et dans votre iCloud si vous synchronisez). La connexion avec Apple est facultative et ne fait que remplir vos informations.
4. **Comment fonctionnent les versions non destructives ?** L’original n’est jamais modifié. Chaque enregistrement crée une nouvelle version avec son filtre, son recadrage, ses réglages et son filigrane ; vous pouvez ouvrir, comparer et partager n’importe laquelle.
5. **Qu’est-ce qui est gratuit, qu’est-ce qui est Pro ?** Gratuit : l’appareil photo, les filtres Original, Noir et Mono, le recadrage et le miroir, Photos, Collections, les widgets, les thèmes et jusqu’à 50 photos enregistrées. Pro : tous les filtres, luminosité, contraste, saturation, filigrane, couleurs d’accent Pro, iCloud et photos illimitées.
6. **Que sont les usages Pro ?** Un pack d’usages Pro permet d’utiliser les filtres et outils Pro sans abonnement : un usage = un filtre ou outil Pro dans une photo enregistrée. Les packs de 25, 50 et 100 n’expirent jamais.
7. **Comment résilier, restaurer ou utiliser un code ?** Résiliez dans Réglages → Compte Apple → Abonnements. Restaurez vos achats et saisissez un code promo App Store dans l’app : Réglages → Achats.
8. **Quels appareils et versions d’iOS sont pris en charge ?** iPhone et iPad avec iOS ou iPadOS 18.0 ou version ultérieure. L’app fonctionne aussi sur Mac avec puce Apple comme app iPad.
9. **Comment demander une fonction ou signaler un bogue ?** Écrivez à hakobghlijyan@gmail.com ou utilisez le formulaire de cette page. Indiquez votre appareil, la version d’iOS et ce qui s’est passé.

### Privacy — Votre vie privée compte
_Dernière mise à jour : décembre 2026_ · **Aucune donnée personnelle collectée**

**1. Résumé.** Noir Studio n’a ni compte, ni publicité, ni analyse, ni suivi. Vos photos, retouches et votre profil restent sur votre appareil ou dans votre iCloud.

**2. Qui sommes-nous.** Noir Studio est créé par Hakob Ghlijyan, développeur indépendant. Contact : hakobghlijyan@gmail.com.

**3. Ce que l’app stocke.** Sur votre appareil : les photos enregistrées, leurs versions et retouches, votre profil (nom, pseudo, photo, e-mail facultatif de « Se connecter avec Apple »), les succès, les réglages et un cache de l’état des achats dans le Trousseau. Le développeur n’en reçoit rien.

**4. iCloud.** Si vous choisissez iCloud, ces données se synchronisent via votre base CloudKit privée. Elle est liée à votre compte Apple et inaccessible au développeur.

**5. Appareil photo et Photos.** L’appareil photo ne sert qu’à prendre les photos que vous décidez de prendre. L’accès à Photos sert à importer les photos choisies et à enregistrer vos retouches. Les deux sont facultatifs et modifiables dans Réglages.

**6. Position.** Si une photo contient une position, l’app peut l’afficher dans Infos et dans un filigrane. Les noms de lieux sont obtenus via le service de géocodage d’Apple. La position n’est jamais envoyée au développeur.

**7. Notifications.** L’app peut envoyer un rappel local avant la fin d’un essai gratuit. Il est créé sur votre appareil et se désactive dans Réglages.

**8. Achats.** Les paiements sont gérés par Apple. L’app sait seulement si vous avez Pro et conserve le solde de vos usages Pro dans le Trousseau de votre appareil.

**9. Ce que nous ne faisons PAS.** Pas de suivi, pas de publicité, pas d’analyse ni de SDK tiers, pas de vente ni de partage de données, pas de profilage.

**10. Journaux de diagnostic.** Les journaux restent sur votre appareil et ne contiennent ni données personnelles ni secrets. Rien n’est envoyé.

**11. Export et suppression.** L’export et le partage conservent les données de vos photos. « Supprimés récemment » garde les photos 3 jours. Dans Réglages, vous pouvez supprimer toutes les données ou réinitialiser les préférences ; dans Profil, réinitialiser votre profil.

**12. Enfants.** L’app ne collecte sciemment de données auprès de personne, enfants compris.

**13. Sécurité.** Les données restent dans le bac à sable de l’app, le Trousseau et votre iCloud privé, protégés par la sécurité d’Apple.

**14. Ce site.** Ce site est statique. Il n’utilise ni cookies de suivi ni analyse.

**15. Contact.** Questions sur la confidentialité : hakobghlijyan@gmail.com.

**Footer:** © 2026 Hakob Ghlijyan · Noir Studio est conçu avec Apple Core Image et SwiftData.

---

## Español (`es`)

**Nav:** Funciones · Pantallas · Resumen · Acerca de · Soporte · Privacidad  
**Badge:** Ya disponible en el App Store  
**Tagline:** Un estudio fotográfico sereno para iPhone y iPad: dispara con un deslizamiento, edita con filtros en vivo y guarda cada versión, con tu propio estilo en blanco y negro.

### Features — Todo para tu foto

1. **Dispara con un deslizamiento** _(Cámara)_ — Desliza a la derecha en la pestaña Editor y la cámara se abre al instante. Las fotos van directas a tu biblioteca.
2. **Filtros con vista previa en vivo** _(Core Image)_ — Noir, Mono, Sepia, Chrome, Vivid y más: ves el resultado en tu foto mientras deslizas.
3. **Recorta, gira y refleja** _(Precisión)_ — Proporciones de 1:1 a 16:9, dial preciso, giro y espejo horizontal o vertical.
4. **Luz, color y marca de agua** _(Ajustes)_ — Brillo, contraste y saturación, y una marca de agua con datos de la cámara, ubicación o tu firma.
5. **Cada edición es una versión** _(Versiones)_ — El original nunca se toca. Cada guardado crea una versión que puedes abrir, comparar y compartir.
6. **Fotos y colecciones** _(Biblioteca)_ — Busca, agrupa y marca favoritas. Álbumes y estadísticas muestran cómo crece tu biblioteca, día a día.
7. **Perfil y logros** _(12 insignias)_ — Añade tu nombre y foto y consigue insignias de bronce a oro al hacer fotos, editar y organizar.
8. **Sincroniza con tu iCloud** _(CloudKit)_ — Opcional. Tus fotos y tu perfil en todos tus dispositivos mediante tu iCloud privado.
9. **Widgets y Centro de control** _(Atajos)_ — Widgets y botones del Centro de control abren la cámara o el editor con un toque.
10. **Hazlo tuyo** _(Temas)_ — Tema claro, oscuro o automático, tu color de acento e iconos alternativos.

### Screens — Descubre Noir Studio en iPhone y iPad
Вкладки: Todo · Portada · Duo · iPhone · iPad · Vídeos

### Overview — Recorrido completo
La guía completa de Ajustes → Ayuda, paso a paso.

### Philosophy — Creación serena. Cero concesiones.
Un estudio rápido y privado con filtros Core Image en vivo, versiones no destructivas y tu propia marca de agua, sin cuenta, sin anuncios y sin rastreo.

- **Dispara y filtra** — Cámara, filtros, recorte y luz en un editor sereno.
- **Versiona y conserva** — Cada edición es una versión; nada se sobrescribe.
- **Logros y sincronización** — Insignias por tu progreso e iCloud privado opcional.

**Aspectos técnicos:** Filtros Core Image y canal de cámara propio; Versiones no destructivas; SwiftData con la base privada de CloudKit; StoreKit 2 (Gratis y Pro), widgets y Centro de control
**Stats:** 100 % nativo, en el dispositivo · 0 rastreadores de datos

### About — Acerca de Noir Studio

Noir Studio es un estudio fotográfico independiente para iPhone y iPad, creado por Hakob Ghlijyan. Nació de una idea: un lugar sereno para hacer fotos, editarlas y guardarlas con un fuerte carácter en blanco y negro.

Dispara con un deslizamiento, aplica filtros en vivo, recorta, ajusta la luz y firma tu trabajo. Cada guardado es una versión independiente, así que el original queda intacto. Las fotos guardadas viven en Fotos y Colecciones, donde las estadísticas muestran cómo crece tu biblioteca.

Tu perfil es solo un nombre y una foto para conservar tus logros: no hay cuenta. Doce insignias, de bronce a oro, premian disparar, editar y organizar. La sincronización con iCloud es opcional y usa tu iCloud privado.

Empieza gratis con los filtros Original, Noir y Mono, el recorte y hasta 50 fotos guardadas. Pro desbloquea todos los filtros y herramientas, colores de acento Pro, iCloud y fotos ilimitadas: mensual, anual, de por vida o con un paquete de usos Pro sin suscripción.

### Support — ¿Cómo podemos ayudar?
Форма: Nombre / Correo / Mensaje / кнопка «Enviar mensaje →»; e-mail: hakobghlijyan@gmail.com

**FAQ**

1. **¿Qué es Noir Studio?** Un estudio fotográfico para iPhone y iPad: cámara con deslizamiento, filtros en vivo, recorte, herramientas de luz y color, marcas de agua, versiones, colecciones, logros y sincronización opcional con iCloud.
2. **¿Se suben mis fotos a servidores externos?** No. Las fotos se procesan en tu dispositivo. Si activas iCloud, los datos van a tu iCloud privado (CloudKit), al que el desarrollador no tiene acceso.
3. **¿Necesito una cuenta?** No. Tu perfil es solo un nombre y una foto guardados en tu dispositivo (y en tu iCloud si sincronizas). Iniciar sesión con Apple es opcional y solo rellena tus datos.
4. **¿Cómo funcionan las versiones no destructivas?** El original nunca cambia. Cada guardado crea una versión nueva con su filtro, recorte, ajustes y marca de agua; puedes abrir, comparar y compartir cualquiera.
5. **¿Qué es gratis y qué es Pro?** Gratis: la cámara, los filtros Original, Noir y Mono, recorte y espejo, Fotos, Colecciones, widgets, temas y hasta 50 fotos guardadas. Pro: todos los filtros, brillo, contraste, saturación, marca de agua, colores de acento Pro, iCloud y fotos ilimitadas.
6. **¿Qué son los usos Pro?** Un paquete de usos Pro permite usar filtros y herramientas Pro sin suscripción: un uso = un filtro o herramienta Pro en una foto guardada. Los paquetes de 25, 50 y 100 no caducan.
7. **¿Cómo cancelo, restauro o canjeo un código?** Cancela en Ajustes → Cuenta de Apple → Suscripciones. Restaura compras y canjea códigos de oferta del App Store en la app: Ajustes → Compras.
8. **¿Qué dispositivos y versiones de iOS son compatibles?** iPhone y iPad con iOS o iPadOS 18.0 o posterior. La app también funciona en Mac con chip Apple como app de iPad.
9. **¿Cómo pido una función o informo de un error?** Escribe a hakobghlijyan@gmail.com o usa el formulario de esta página. Indica tu dispositivo, la versión de iOS y qué ocurrió.

### Privacy — Tu privacidad importa
_Última actualización: diciembre de 2026_ · **Cero recopilación de datos personales**

**1. Resumen.** Noir Studio no tiene cuentas, anuncios, analíticas ni rastreo. Tus fotos, ediciones y perfil se quedan en tu dispositivo o en tu iCloud.

**2. Quiénes somos.** Noir Studio es obra de Hakob Ghlijyan, desarrollador independiente. Contacto: hakobghlijyan@gmail.com.

**3. Qué guarda la app.** En tu dispositivo: las fotos que guardas, sus versiones y ediciones, tu perfil (nombre, apodo, foto, correo opcional de «Iniciar sesión con Apple»), logros, ajustes y una caché del estado de compras en el llavero. El desarrollador no recibe nada de esto.

**4. iCloud.** Si eliges iCloud, estos datos se sincronizan mediante tu base de datos privada de CloudKit. Está vinculada a tu cuenta de Apple y el desarrollador no puede acceder a ella.

**5. Cámara y Fotos.** La cámara solo se usa para hacer las fotos que decides hacer. El acceso a Fotos sirve para importar las fotos que eliges y guardar tus ediciones. Ambos son opcionales y se cambian en Ajustes.

**6. Ubicación.** Si una foto tiene datos de ubicación, la app puede mostrarlos en Información y en una marca de agua. Los nombres de lugares se obtienen con el servicio de geocodificación de Apple. La ubicación nunca se envía al desarrollador.

**7. Notificaciones.** La app puede enviar un recordatorio local antes de que termine una prueba gratuita. Se crea en tu dispositivo y se desactiva en Ajustes.

**8. Compras.** Apple gestiona los pagos. La app solo sabe si tienes Pro y guarda el saldo de tus usos Pro en el llavero de tu dispositivo.

**9. Lo que NO hacemos.** Sin rastreo, sin publicidad, sin analíticas ni SDK de terceros, sin venta ni cesión de datos, sin perfilado.

**10. Registros de diagnóstico.** Los registros se quedan en tu dispositivo y no contienen datos personales ni secretos. No se sube nada.

**11. Exportación y borrado.** Exportar y compartir conservan los datos de tus fotos. «Eliminados recientemente» guarda las fotos 3 días. En Ajustes puedes borrar todos los datos o restablecer preferencias, y en Perfil restablecer tu perfil.

**12. Menores.** La app no recopila a sabiendas datos de nadie, tampoco de menores.

**13. Seguridad.** Los datos permanecen en el entorno protegido de la app, el llavero y tu iCloud privado, con la seguridad de Apple.

**14. Este sitio web.** Este sitio es estático. No usa cookies de rastreo ni analíticas.

**15. Contacto.** Preguntas sobre privacidad: hakobghlijyan@gmail.com.

**Footer:** © 2026 Hakob Ghlijyan · Noir Studio está hecho con Apple Core Image y SwiftData.

---

## Italiano (`it`)

**Nav:** Funzioni · Schermate · Panoramica · Info · Assistenza · Privacy  
**Badge:** Ora disponibile su App Store  
**Tagline:** Uno studio fotografico sereno per iPhone e iPad: scatta con uno swipe, modifica con filtri in tempo reale, conserva ogni versione, nel tuo stile in bianco e nero.

### Features — Tutto per la tua foto

1. **Scatta con uno swipe** _(Fotocamera)_ — Scorri a destra nella scheda Editor e la fotocamera si apre subito. Gli scatti vanno direttamente nella libreria.
2. **Filtri con anteprima in tempo reale** _(Core Image)_ — Noir, Mono, Sepia, Chrome, Vivid e altri: vedi il risultato sulla foto mentre scorri.
3. **Ritaglia, ruota e specchia** _(Precisione)_ — Proporzioni da 1:1 a 16:9, ghiera precisa, rotazione e specchio orizzontale o verticale.
4. **Luce, colore e filigrana** _(Regola)_ — Luminosità, contrasto e saturazione, più una filigrana con dati della fotocamera, posizione o la tua firma.
5. **Ogni modifica è una versione** _(Versioni)_ — L’originale non viene mai toccato. Ogni salvataggio crea una versione da aprire, confrontare e condividere.
6. **Foto e raccolte** _(Libreria)_ — Cerca, raggruppa, segna i preferiti. Album e statistiche mostrano come cresce la libreria, giorno per giorno.
7. **Profilo e traguardi** _(12 badge)_ — Aggiungi nome e foto e raccogli badge dal bronzo all’oro scattando, modificando e organizzando.
8. **Sincronizza con iCloud** _(CloudKit)_ — Facoltativo. Foto e profilo su tutti i tuoi dispositivi tramite il tuo iCloud privato.
9. **Widget e Centro di Controllo** _(Scorciatoie)_ — Widget e pulsanti del Centro di Controllo aprono fotocamera o editor con un tocco.
10. **Rendilo tuo** _(Temi)_ — Tema chiaro, scuro o automatico, il tuo colore di risalto e icone alternative.

### Screens — Scopri Noir Studio su iPhone e iPad
Вкладки: Tutto · Copertina · Duo · iPhone · iPad · Video

### Overview — Tour completo
La guida completa da Impostazioni → Aiuto, passo dopo passo.

### Philosophy — Creatività serena. Zero compromessi.
Uno studio veloce e privato con filtri Core Image in tempo reale, versioni non distruttive e la tua filigrana: niente account, niente pubblicità, niente tracciamento.

- **Scatta e filtra** — Fotocamera, filtri, ritaglio e luce in un unico editor sereno.
- **Versioni e archivio** — Ogni modifica è una versione; nulla viene sovrascritto.
- **Traguardi e sincronizzazione** — Badge per i tuoi progressi e iCloud privato facoltativo.

**Aspetti tecnici:** Filtri Core Image e pipeline fotocamera dedicata; Versioni non distruttive; SwiftData con il database privato CloudKit; StoreKit 2 (Gratis e Pro), widget e Centro di Controllo
**Stats:** 100% nativo, sul dispositivo · 0 tracker di dati

### About — Info su Noir Studio

Noir Studio è uno studio fotografico indipendente per iPhone e iPad, creato da Hakob Ghlijyan. Nasce da un’idea: un posto sereno dove scattare, modificare e conservare le foto con un forte carattere in bianco e nero.

Scatta con uno swipe, applica filtri in tempo reale, ritaglia, regola la luce e firma il tuo lavoro. Ogni salvataggio è una versione separata, quindi l’originale resta intatto. Le foto salvate stanno in Foto e Raccolte, dove le statistiche mostrano la crescita della libreria.

Il profilo è solo un nome e una foto per conservare i traguardi: non esiste un account. Dodici badge, dal bronzo all’oro, premiano scatti, modifiche e ordine. La sincronizzazione iCloud è facoltativa e usa il tuo iCloud privato.

Inizia gratis con i filtri Original, Noir e Mono, il ritaglio e fino a 50 foto salvate. Pro sblocca tutti i filtri e gli strumenti, i colori di risalto Pro, iCloud e foto illimitate: mensile, annuale, a vita o con un pacchetto di usi Pro senza abbonamento.

### Support — Come possiamo aiutarti?
Форма: Nome / E-mail / Messaggio / кнопка «Invia messaggio →»; e-mail: hakobghlijyan@gmail.com

**FAQ**

1. **Che cos’è Noir Studio?** Uno studio fotografico per iPhone e iPad: fotocamera con swipe, filtri in tempo reale, ritaglio, strumenti di luce e colore, filigrane, versioni, raccolte, traguardi e sincronizzazione iCloud facoltativa.
2. **Le mie foto vengono caricate su server esterni?** No. Le foto sono elaborate sul tuo dispositivo. Se attivi iCloud, i dati vanno nel tuo iCloud privato (CloudKit), a cui lo sviluppatore non ha accesso.
3. **Serve un account?** No. Il profilo è solo un nome e una foto salvati sul dispositivo (e nel tuo iCloud se sincronizzi). L’accesso con Apple è facoltativo e compila soltanto i tuoi dati.
4. **Come funzionano le versioni non distruttive?** L’originale non cambia mai. Ogni salvataggio crea una nuova versione con filtro, ritaglio, regolazioni e filigrana; puoi aprire, confrontare e condividere qualsiasi versione.
5. **Cosa è gratis e cosa è Pro?** Gratis: fotocamera, filtri Original, Noir e Mono, ritaglio e specchio, Foto, Raccolte, widget, temi e fino a 50 foto salvate. Pro: tutti i filtri, luminosità, contrasto, saturazione, filigrana, colori di risalto Pro, iCloud e foto illimitate.
6. **Che cosa sono gli usi Pro?** Un pacchetto di usi Pro permette di usare filtri e strumenti Pro senza abbonamento: un uso = un filtro o strumento Pro in una foto salvata. I pacchetti da 25, 50 e 100 non scadono.
7. **Come annullo, ripristino o riscatto un codice?** Annulla in Impostazioni → Apple Account → Abbonamenti. Ripristina gli acquisti e riscatta i codici promozionali dell’App Store nell’app: Impostazioni → Acquisti.
8. **Quali dispositivi e versioni di iOS sono supportati?** iPhone e iPad con iOS o iPadOS 18.0 o successivo. L’app funziona anche su Mac con chip Apple come app per iPad.
9. **Come richiedo una funzione o segnalo un bug?** Scrivi a hakobghlijyan@gmail.com o usa il modulo in questa pagina. Indica dispositivo, versione di iOS e cosa è successo.

### Privacy — La tua privacy conta
_Ultimo aggiornamento: dicembre 2026_ · **Nessun dato personale raccolto**

**1. In breve.** Noir Studio non ha account, pubblicità, analisi né tracciamento. Foto, modifiche e profilo restano sul tuo dispositivo o nel tuo iCloud.

**2. Chi siamo.** Noir Studio è creato da Hakob Ghlijyan, sviluppatore indipendente. Contatto: hakobghlijyan@gmail.com.

**3. Cosa conserva l’app.** Sul dispositivo: le foto salvate, versioni e modifiche, il profilo (nome, nickname, foto, e-mail facoltativa da «Accedi con Apple»), i traguardi, le impostazioni e una cache dello stato degli acquisti nel Portachiavi. Lo sviluppatore non riceve nulla di tutto ciò.

**4. iCloud.** Se scegli iCloud, questi dati si sincronizzano tramite il tuo database CloudKit privato. È legato al tuo Apple Account e non è accessibile allo sviluppatore.

**5. Fotocamera e Foto.** La fotocamera serve solo a scattare le foto che decidi di scattare. L’accesso a Foto serve a importare le foto scelte e a salvare le modifiche. Entrambi sono facoltativi e modificabili in Impostazioni.

**6. Posizione.** Se una foto ha dati di posizione, l’app può mostrarli in Info e in una filigrana. I nomi dei luoghi si ottengono tramite il servizio di geocodifica di Apple. La posizione non viene mai inviata allo sviluppatore.

**7. Notifiche.** L’app può inviare un promemoria locale prima della fine di una prova gratuita. Viene creato sul dispositivo e si disattiva in Impostazioni.

**8. Acquisti.** I pagamenti sono gestiti da Apple. L’app sa solo se hai Pro e conserva il saldo degli usi Pro nel Portachiavi del dispositivo.

**9. Cosa NON facciamo.** Nessun tracciamento, nessuna pubblicità, nessuna analisi o SDK di terze parti, nessuna vendita o condivisione di dati, nessuna profilazione.

**10. Log diagnostici.** I log restano sul dispositivo e non contengono dati personali né segreti. Non viene caricato nulla.

**11. Esportazione ed eliminazione.** Esporta e condividi mantengono i dati delle foto. «Eliminati di recente» conserva le foto per 3 giorni. In Impostazioni puoi eliminare tutti i dati o reimpostare le preferenze, in Profilo reimpostare il profilo.

**12. Minori.** L’app non raccoglie consapevolmente dati da nessuno, minori inclusi.

**13. Sicurezza.** I dati restano nella sandbox dell’app, nel Portachiavi e nel tuo iCloud privato, protetti dalla sicurezza di Apple.

**14. Questo sito.** Questo sito è statico. Non usa cookie di tracciamento né analisi.

**15. Contatti.** Domande sulla privacy: hakobghlijyan@gmail.com.

**Footer:** © 2026 Hakob Ghlijyan · Noir Studio è realizzata con Apple Core Image e SwiftData.

---

## Deutsch (`de`)

**Nav:** Funktionen · Screens · Überblick · Über · Support · Datenschutz  
**Badge:** Jetzt im App Store  
**Tagline:** Ein ruhiges Fotostudio für iPhone und iPad: per Wischgeste fotografieren, mit Live-Filtern bearbeiten, jede Version behalten – in deinem eigenen Schwarz-Weiß-Stil.

### Features — Alles für dein Foto

1. **Fotografieren per Wischgeste** _(Kamera)_ — Wische im Tab „Editor“ nach rechts, und die Kamera öffnet sofort. Aufnahmen landen direkt in deiner Mediathek.
2. **Filter mit Live-Vorschau** _(Core Image)_ — Noir, Mono, Sepia, Chrome, Vivid und mehr – du siehst das Ergebnis auf deinem Foto, während du wischst.
3. **Zuschneiden, Drehen, Spiegeln** _(Präzision)_ — Seitenverhältnisse von 1:1 bis 16:9, präzises Rad, Drehen und Spiegeln horizontal oder vertikal.
4. **Licht, Farbe und Wasserzeichen** _(Feinabstimmung)_ — Helligkeit, Kontrast und Sättigung sowie ein Wasserzeichen mit Kamerainfos, Standort oder deiner Signatur.
5. **Jede Bearbeitung ist eine Version** _(Versionen)_ — Das Original bleibt unberührt. Jedes Sichern erzeugt eine Version, die du öffnen, vergleichen und teilen kannst.
6. **Fotos und Sammlungen** _(Mediathek)_ — Suchen, gruppieren, Favoriten. Alben und Statistiken zeigen, wie deine Mediathek wächst, Tag für Tag.
7. **Profil und Erfolge** _(12 Abzeichen)_ — Füge Namen und Foto hinzu und sammle Abzeichen von Bronze bis Gold beim Fotografieren, Bearbeiten und Ordnen.
8. **Mit iCloud synchronisieren** _(CloudKit)_ — Optional. Deine Fotos und dein Profil auf allen Geräten über deine private iCloud.
9. **Widgets und Kontrollzentrum** _(Kurzbefehle)_ — Widgets und Kontrollzentrum-Tasten öffnen Kamera oder Editor mit einem Tipp.
10. **Gestalte es dir** _(Designs)_ — Helles, dunkles oder automatisches Design, deine Akzentfarbe und alternative App-Symbole.

### Screens — Entdecke Noir Studio auf iPhone und iPad
Вкладки: Alle · Cover · Duo · iPhone · iPad · Videos

### Overview — Komplette Einführung
Die vollständige Anleitung aus Einstellungen → Hilfe, Schritt für Schritt.

### Philosophy — Ruhiger kreativer Fluss. Keine Kompromisse.
Ein schnelles, privates Studio mit Core-Image-Live-Filtern, nicht-destruktiven Versionen und deinem eigenen Wasserzeichen – ohne Konto, Werbung und Tracking.

- **Fotografieren und filtern** — Kamera, Filter, Zuschnitt und Licht in einem ruhigen Editor.
- **Versionieren und behalten** — Jede Bearbeitung ist eine Version; nichts wird überschrieben.
- **Erfolge und Synchronisierung** — Abzeichen für deinen Fortschritt und optionale private iCloud.

**Technische Eckpunkte:** Core-Image-Filter und eigene Kamera-Pipeline; Nicht-destruktive Versionen; SwiftData mit privater CloudKit-Datenbank; StoreKit 2 (Gratis und Pro), Widgets und Kontrollzentrum
**Stats:** 100 % nativ, auf dem Gerät · 0 Daten-Tracker

### About — Über Noir Studio

Noir Studio ist ein unabhängiges Fotostudio für iPhone und iPad von Hakob Ghlijyan. Es begann mit einer Idee: ein ruhiger Ort zum Fotografieren, Bearbeiten und Aufbewahren mit starkem Schwarz-Weiß-Charakter.

Fotografiere per Wischgeste, wende Live-Filter an, schneide zu, passe das Licht an und signiere deine Arbeit. Jedes Sichern ist eine eigene Version, das Original bleibt unberührt. Gesicherte Fotos findest du unter Fotos und Sammlungen, wo Statistiken das Wachstum deiner Mediathek zeigen.

Dein Profil besteht nur aus Name und Foto, um deine Erfolge zu behalten – es gibt kein Konto. Zwölf Abzeichen von Bronze bis Gold belohnen Fotografieren, Bearbeiten und Ordnen. Die iCloud-Synchronisierung ist optional und nutzt deine private iCloud.

Starte gratis mit den Filtern Original, Noir und Mono, Zuschnitt und bis zu 50 gesicherten Fotos. Pro schaltet alle Filter und Werkzeuge, Pro-Akzentfarben, iCloud und unbegrenzt Fotos frei – monatlich, jährlich, lebenslang oder mit einem Paket Pro-Nutzungen ohne Abo.

### Support — Wie können wir helfen?
Форма: Name / E-Mail / Nachricht / кнопка «Nachricht senden →»; e-mail: hakobghlijyan@gmail.com

**FAQ**

1. **Was ist Noir Studio?** Ein Fotostudio für iPhone und iPad: Wisch-Kamera, Live-Filter, Zuschnitt, Licht- und Farbwerkzeuge, Wasserzeichen, Versionen, Sammlungen, Erfolge und optionale iCloud-Synchronisierung.
2. **Werden meine Fotos auf externe Server hochgeladen?** Nein. Fotos werden auf deinem Gerät verarbeitet. Wenn du iCloud aktivierst, gehen Daten in deine private iCloud (CloudKit), auf die der Entwickler keinen Zugriff hat.
3. **Brauche ich ein Konto?** Nein. Dein Profil besteht nur aus Name und Foto auf deinem Gerät (und in deiner iCloud, wenn du synchronisierst). Die Anmeldung mit Apple ist optional und füllt nur deine Angaben aus.
4. **Wie funktionieren nicht-destruktive Versionen?** Das Original wird nie verändert. Jedes Sichern erzeugt eine neue Version mit Filter, Zuschnitt, Anpassungen und Wasserzeichen; jede Version kannst du öffnen, vergleichen und teilen.
5. **Was ist gratis und was Pro?** Gratis: Kamera, Filter Original, Noir und Mono, Zuschneiden und Spiegeln, Fotos, Sammlungen, Widgets, Designs und bis zu 50 gesicherte Fotos. Pro: alle Filter, Helligkeit, Kontrast, Sättigung, Wasserzeichen, Pro-Akzentfarben, iCloud und unbegrenzt Fotos.
6. **Was sind Pro-Nutzungen?** Ein Paket Pro-Nutzungen erlaubt Pro-Filter und -Werkzeuge ohne Abo: eine Nutzung = ein Pro-Filter oder -Werkzeug in einem gesicherten Foto. Pakete mit 25, 50 und 100 verfallen nie.
7. **Wie kündige, stelle ich wieder her oder löse einen Code ein?** Kündigen unter Einstellungen → Apple-Account → Abonnements. Käufe wiederherstellen und App-Store-Angebotscodes einlösen in der App: Einstellungen → Käufe.
8. **Welche Geräte und iOS-Versionen werden unterstützt?** iPhone und iPad mit iOS oder iPadOS 18.0 oder neuer. Die App läuft auch auf Macs mit Apple-Chip als iPad-App.
9. **Wie wünsche ich mir eine Funktion oder melde einen Fehler?** Schreibe an hakobghlijyan@gmail.com oder nutze das Formular auf dieser Seite. Nenne Gerät, iOS-Version und was passiert ist.

### Privacy — Dein Datenschutz zählt
_Zuletzt aktualisiert: Dezember 2026_ · **Keine Erhebung personenbezogener Daten**

**1. Kurzfassung.** Noir Studio hat keine Konten, keine Werbung, keine Analyse und kein Tracking. Deine Fotos, Bearbeitungen und dein Profil bleiben auf deinem Gerät oder in deiner iCloud.

**2. Wer wir sind.** Noir Studio stammt von Hakob Ghlijyan, einem unabhängigen Entwickler. Kontakt: hakobghlijyan@gmail.com.

**3. Was die App speichert.** Auf deinem Gerät: gesicherte Fotos, ihre Versionen und Bearbeitungen, dein Profil (Name, Spitzname, Foto, optionale E-Mail aus „Mit Apple anmelden“), Erfolge, Einstellungen und ein Cache des Kaufstatus im Schlüsselbund. Der Entwickler erhält nichts davon.

**4. iCloud.** Wenn du iCloud wählst, werden diese Daten über deine private CloudKit-Datenbank synchronisiert. Sie ist an deinen Apple-Account gebunden und für den Entwickler nicht zugänglich.

**5. Kamera und Fotos.** Die Kamera dient nur dazu, die Fotos aufzunehmen, die du aufnehmen willst. Der Zugriff auf Fotos dient dem Import gewählter Fotos und dem Sichern deiner Bearbeitungen. Beides ist optional und in den Einstellungen änderbar.

**6. Standort.** Hat ein Foto Standortdaten, kann die App sie in den Infos und in einem Wasserzeichen anzeigen. Ortsnamen werden über Apples Geocoding-Dienst ermittelt. Der Standort wird nie an den Entwickler gesendet.

**7. Mitteilungen.** Die App kann vor Ende einer Testphase eine lokale Erinnerung senden. Sie entsteht auf deinem Gerät und lässt sich in den Einstellungen abschalten.

**8. Käufe.** Zahlungen werden von Apple abgewickelt. Die App erfährt nur, ob du Pro hast, und speichert das Guthaben deiner Pro-Nutzungen im Schlüsselbund deines Geräts.

**9. Was wir NICHT tun.** Kein Tracking, keine Werbung, keine Analyse oder SDKs von Dritten, kein Verkauf und keine Weitergabe von Daten, kein Profiling.

**10. Diagnoseprotokolle.** Protokolle bleiben auf deinem Gerät und enthalten keine personenbezogenen Daten oder Geheimnisse. Es wird nichts hochgeladen.

**11. Export und Löschung.** Export und Teilen behalten deine Fotodaten. „Zuletzt gelöscht“ behält Fotos 3 Tage. In den Einstellungen kannst du alle Daten löschen oder Einstellungen zurücksetzen, im Profil dein Profil zurücksetzen.

**12. Kinder.** Die App erhebt wissentlich keine Daten von irgendjemandem, auch nicht von Kindern.

**13. Sicherheit.** Daten bleiben in der App-Sandbox, im Schlüsselbund und in deiner privaten iCloud, geschützt durch Apples Sicherheit.

**14. Diese Website.** Diese Seite ist statisch. Sie nutzt keine Tracking-Cookies und keine Analyse.

**15. Kontakt.** Fragen zum Datenschutz: hakobghlijyan@gmail.com.

**Footer:** © 2026 Hakob Ghlijyan · Noir Studio wurde mit Apple Core Image und SwiftData entwickelt.

---

