# Review Notes — Noir Studio 1.0.0 / Заметки для App Review

> Вставляются в App Store Connect → версия 1.0.0 → **App Review Information → Notes** (английский — ревьюеры читают его). **Sign-in required: выключено** (аккаунта нет). Контакт (имя, телефон, e-mail) — ваш. Лимит Notes — 4000 символов; текст ниже ~2900.
> Приложение просит доступ к камере, «Фото» и уведомлениям — всё необязательно; причины написаны в Info.plist и на экране разрешений.

## 1. Notes (вставить как есть / paste as is)

```
Noir Studio 1.0.0 is free to download. No account or sign-in is needed.

HOW THE APP WORKS
• Free mode: the camera (swipe right on the Editor tab, or tap the camera button), the Original, Noir and Mono filters, crop and flip, Photos, Collections, profile and achievements, widgets and themes. Up to 50 photos can be saved.
• Pro unlocks the other filters (Sepia, Chrome, Vivid, Dramatic, Vintage, Cold, Warm), brightness, contrast, saturation, the watermark, Pro accent colours, iCloud sync and removes the 50-photo limit. A crown icon marks Pro tools in the editor.
• Data is never deleted when Pro ends: saved photos stay on the device. If iCloud sync was on, the app keeps working locally.

IN-APP PURCHASES (6)
• Subscription group "Noir Studio Premium": Premium Monthly and Premium Yearly (auto-renewing, 7-day free trial for new subscribers).
• Premium Lifetime (non-consumable, Family Sharing enabled).
• Premium Pack Small / Medium / Large (consumable: 25 / 50 / 100 Pro uses). One use = one Pro filter or tool in a saved photo. The balance is stored in the Keychain and shown in Settings → Pro uses.

WHERE TO FIND THEM
• The paywall appears after onboarding for users without Pro, or open Settings → "See Pro" / "Get Lifetime", or tap any crown icon in the editor.
• Packs are in the lower part of the paywall, under "Or buy Pro uses".
• Restore Purchases and Redeem Code: Settings → Purchases, and on the paywall. Terms of Use (Apple standard EULA) and Privacy Policy links are at the bottom of the paywall.

HOW TO TRY PRO QUICKLY
• Editor → Open Editor → pick a photo → swipe to a filter with a crown (for example Sepia) → Save: the paywall or the use-of-a-pack prompt appears.

PERMISSIONS (all optional)
• Camera: to take photos. Photos: to import a photo and to save the edited result. Notifications: one local reminder before a free trial ends.
• Sign in with Apple (Profile) is optional and only fills in the name and e-mail on the profile screen.

TESTING
• Use a Sandbox Apple Account. In Sandbox the 7-day trial and renewals are accelerated.
• iCloud sync (Settings → iCloud, Pro only) needs the tester to be signed in to iCloud on the device.
• The app collects no personal data and has no ads or tracking.
```

## 2. Короткий ответ в Resolution Center / Short reply
```
Thank you for the review. Noir Studio is free; the camera, three filters, crop and up to 50 saved photos are free, and Pro (monthly, yearly with a 7-day trial, or lifetime) or consumable packs unlock the other filters and tools. Restore Purchases and Redeem Code are in Settings → Purchases and on the paywall. Terms of Use and Privacy Policy are linked on the paywall. No account is required.
```

## 3. Перед отправкой / Before submitting
- [ ] Paywall: цена, период, автопродление, Terms of Use и Privacy Policy видны; есть Restore. **Ссылки Privacy/Terms на paywall появляются, только когда `AppLinks.privacyPolicy` не `nil`** — в N-25 это уже заполнено (`AppLinks.swift`), проверьте на TestFlight-сборке.
- [ ] В Free режиме кнопка «Continue with limits» закрывает paywall.
- [ ] Все 6 продуктов **Ready to Submit**, у каждого скриншот и локализации (`StoreKit-ASC.md`).
- [ ] Сборка из TestFlight прошла покупки в Sandbox (месяц, год, lifetime, паки), Restore, offer code.
- [ ] Описание версии содержит условия подписки и ссылки (`AppStore-Listing.md`).
- [ ] Запись экрана на реальном устройстве приложена к Review (камера, редактор, paywall) — заранее, чтобы не было вопросов по гайдлайну 2.1.
- [ ] Контакт в App Review Information заполнен.
