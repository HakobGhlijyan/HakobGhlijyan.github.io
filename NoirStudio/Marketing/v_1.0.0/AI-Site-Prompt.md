# AI-Site-Prompt — промпт для сайта Noir Studio / Prompt for the Noir Studio website

> Как пользоваться: откройте чат с AI-ассистентом для вёрстки, **приложите** файлы из списка «Вход», вставьте блок «ПРОМПТ» целиком. Результат положить в репозиторий `hakobghlijyan.github.io` в папку `NoirStudio/` (рядом с `FilterStudio/`, `Nightwell/`, `CentSweep/`). Ссылки: `…/NoirStudio/`, `#privacy`, `#support` — они уже прописаны в приложении (`AppLinks`) и в листинге.

## Вход (приложить) / Inputs
| Файл | Для чего |
|---|---|
| `Release/1.0.0/site/texts.json` | **все тексты сайта** на 6 языках: hero, Features, Screens, Philosophy, About, Support/FAQ, Privacy, footer; листинг |
| `Docs/ONBOARDING_TEXTS.md` и `Docs/APP_TEXTS_ALL.csv` | Overview (полный гайд, 18 шагов) и короткий тур (7 шагов), 6 языков |
| `Docs/ONBOARDING_SCREENSHOTS.md` | какой скриншот к какому шагу |
| `Release/1.0.0/Media-Checklist.md` | имена и папки медиа |
| Скриншоты, видео, PNG достижений, иконка | `assets/` по таблице из Media-Checklist |
| Исходник сайта Filter Studio (HTML/CSS/JS из `FilterStudio/`) | **эталон структуры и стиля** |

## ПРОМПТ / PROMPT
```
You are a senior front-end engineer. Build the product website for the iOS app "Noir Studio" as a STATIC site (plain HTML + CSS + vanilla JS, no framework, no build step, no trackers, no cookies) for GitHub Pages at https://hakobghlijyan.github.io/NoirStudio/ .

REFERENCE
The site must be a near-exact structural twin of https://hakobghlijyan.github.io/FilterStudio/ — same layout system, section order, components and interactions — restyled for Noir Studio (black-and-white photo studio: near-black background, white text, one warm yellow accent; in light mode a neutral light grey/white version). Reuse the Filter Studio source files I attached as the starting point and replace branding, texts and media. Do not copy Filter Studio texts, names, URLs or its App Store ID.

TEXTS — SINGLE SOURCE
All copy comes from the attached texts.json (languages: en, ru, fr, es, it, de). Never invent or rewrite copy. Keys per language: nav, badge, tagline, features_title, features[10] (title, tag, text), screens_title, screens_tabs, overview_title, overview_lead, philosophy_title, philosophy_lead, pillars, architecture, stats, about_title, about[4], support_title, support_form, email, faq[9], privacy_title, privacy_updated, privacy_headline, privacy[15] (heading, text), footer. Put the data into one assets/texts.json (copy) and render every language from it with JS; default language = browser language if supported, else English; a visible language switcher (6 languages); remember the choice in localStorage inside try/catch only (no cookies). Update <html lang>, <title> and meta description when the language changes.

SECTIONS (in this order, with these anchors)
1. Header: logo "Noir Studio", nav = nav[] linking to #features #screens #overview #about #support #privacy, language switcher, theme toggle (dark default, light, auto).
2. Hero (#top): app icon, name "Noir Studio", tagline, badge, App Store badge button (official black badge SVG; href is a placeholder "#" until the App Store ID is known — keep it in ONE JS/config constant APP_STORE_URL), and a device mock cluster (iPhone + iPad) using assets/cover.png.
3. #features: features_title + 10 feature cards (title, small tag chip, text) — a responsive grid with subtle hover. Below the cards, a "mini guide": the 7-step short tour as a horizontal carousel (image features/NN.png + title + text from Docs/ONBOARDING_TEXTS.md, "Welcome tour" section).
4. #screens: screens_title + tabs screens_tabs = All / Cover / Duo / iPhone / iPad / Videos. Masonry/grid of device screenshots (assets/iphone-*, ipad-*, duo-*, cover) with lightbox; the Videos tab plays assets/video-*.mp4 (muted, playsinline, controls, poster, preload="none").
5. #overview: overview_title + overview_lead + the FULL GUIDE: 18 steps from Docs/ONBOARDING_TEXTS.md ("Full guide" section) as a step list/carousel with the image overview/NN.png, step counter "01 / 18", previous/next, keyboard arrows, swipe on touch. Titles and texts per language from the Docs file.
6. Philosophy: philosophy_title, philosophy_lead, three pillars, "architecture" bullets, two stats.
7. Achievements strip: show the 12 achievement badges (assets/achievements/*.png, Bronze/Silver/Gold levels) as a small gallery with the "Profile and achievements" feature text.
8. #about: about_title + 4 paragraphs + a short list: Camera, Filters, Versions, Collections, Profile & Achievements, iCloud (optional), Widgets & Control Center.
9. #support: support_title, a contact form (name, email, message; labels from support_form) that opens a mailto: to the email key with subject "Noir Studio support" and the message in the body (no backend), plus the FAQ accordion (faq[9], one open at a time, aria-expanded).
10. #privacy: privacy_title, privacy_updated, the privacy_headline badge, and the 15 sections as numbered blocks. This page is the app's Privacy Policy URL (https://hakobghlijyan.github.io/NoirStudio/#privacy) — the hash must scroll to the section and the section must be readable on its own.
11. Footer: footer text, links to the other apps (Filter Studio, Nightwell, CentSweep) and the developer portfolio https://hakobghlijyan.github.io/ .

PRODUCT FACTS (do not contradict)
• iPhone and iPad, iOS/iPadOS 18.0+; also runs on Apple-silicon Macs as an iPad app.
• Free download. Free tier: camera, Original/Noir/Mono filters, crop and flip, Photos, Collections, profile and achievements, widgets, themes, up to 50 saved photos. Pro: all filters, brightness/contrast/saturation, watermark, Pro accent colours, iCloud sync, unlimited photos. Pro is a monthly or yearly subscription (7-day free trial for new subscribers), a Lifetime purchase, or consumable packs of 25/50/100 Pro uses. Do NOT show prices on the site (they depend on the country) and do NOT say "paid app".
• No account, no ads, no tracking; photos stay on the device; iCloud sync is optional (user's private CloudKit database).
• 12 achievements × Bronze/Silver/Gold. Do NOT mention App Lock unless the owner adds it to texts.json.
• Support e-mail and legal texts exactly as in texts.json.

DESIGN & UX
• Mobile-first, fluid typography, CSS variables for theme (dark default + light + prefers-color-scheme), 8-pt spacing, rounded 24 px cards, glass-like header blur, smooth anchors with scroll-margin for the sticky header, reduced-motion respected.
• Images: width/height attributes, loading="lazy", srcset with webp where I provide it; videos never autoplay with sound.
• Accessibility: semantic landmarks, one <h1>, skip link, visible focus, alt text from the step titles, contrast ≥ 4.5:1, keyboard operable tabs/accordion/carousel/lightbox, aria-labels for icon buttons.
• Performance: no external fonts (system font stack SF Pro / -apple-system), no CDN scripts, total JS < 40 KB, Lighthouse ≥ 95 in all four categories.
• SEO/share: <title>, meta description, canonical, Open Graph + Twitter card (assets/og-image.png 1200×630), JSON-LD SoftwareApplication (applicationCategory "PhotographyApplication", operatingSystem "iOS 18.0+", offers price 0), sitemap-friendly hash anchors, favicon + apple-touch-icon.
• Privacy of the site itself: no analytics, no cookies, no third-party requests.

DELIVERABLE
A folder NoirStudio/ containing: index.html, css/style.css, js/app.js, assets/ (texts.json + the media I provide), README.md (how to run locally, how to add a language, how to update texts: edit texts.json only, how to set APP_STORE_URL). Then a short checklist of what you verified: all 6 languages render, every anchor works, the hash #privacy and #support open the right section, theme toggle, keyboard navigation, no console errors, no network requests outside the site.

If any media file is missing, use a clearly marked placeholder (grey card with the expected file name) — never stock images, never invented UI.
```

## Вторая задача  / second task — карточка в портфолио
```
In the portfolio https://hakobghlijyan.github.io/ add a fourth app card "Noir Studio" — tagline "Photo Camera & Black-and-White Editor", tech "Core Image · SwiftData · CloudKit · StoreKit 2", links: Open → /NoirStudio/ and the App Store badge (placeholder until the ID is known). Keep the card style identical to Filter Studio and update the "3 scaled production apps" stat to 4.
```

## Что проверить после / Review after
- [ ] Все 6 языков, нет обрезанных строк; `#privacy` и `#support` открываются прямым переходом.
- [ ] Нет упоминания цен, «платное приложение», App Lock.
- [ ] Бейдж App Store: подставить ссылку после получения Apple ID (`APP_STORE_URL`), затем в приложении `AppLinks.appStoreReview` + `isReviewAvailable = true`.
- [ ] Страница Privacy совпадает с ответом «Data Not Collected» и с `PrivacyInfo.xcprivacy`.
