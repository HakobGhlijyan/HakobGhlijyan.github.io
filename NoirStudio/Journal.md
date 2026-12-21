# Noir Studio — Engineering Journal

## December 21, 2026 — Website Creation (Filter Studio Twin)
- Built `NoirStudio/` as a structural twin of `FilterStudio/` using a neutral charcoal-grey palette (`#121316`, `#18191d`, `#222429`) and Noir Crimson (`#BB5756`) accent.
- Added 7-step Welcome Tour (`Features`), 12 Achievement badges strip, 24 device screenshots (`Screens`: iPhone Duo, iPhone 18 Pro Max, iPad Pro), and 18-step Full Guide (`Overview`).
- Wired Web3Forms (`dcb5a37e-085c-4e1c-8ebc-bd7e29968098`) in `#panel-support` and standalone `support/index.html`.
- Added 15-section Privacy Policy in `#panel-privacy` and standalone `privacy/index.html`.
- Generated 6-language localizations (`en`, `ru`, `fr`, `de`, `es`, `it`) from `Marketing/v_1.0.0/site/texts.json` and `ONBOARDING_TEXTS.md`.

### Refinement Pass
- Replaced `.live-card` App Store SVG badge with `Coming Soon` button.
- Added spacing to `.filter-bar` in `Screens`.
- Converted 12 achievements into a 12-row interactive list (4 levels per row) + `2×2` canvas preview with localized descriptions in 6 languages.
- **Context Canvas (`About`, `Support`, `Privacy`):** Switched right-side `.canvas-context` images from individual iPhone screenshots to `images/site media/cover.png` across all three panels.
