# Session Handoff — Repository Restructuring (`resource/`, `docs/`) & Asset Cleanup

**Date:** December 21, 2026  
**Active Branch:** `dev/MyPortfolio2026_12_New_Noir_Studio_Realize`  
**Current Status:** ✅ Repository restructured (`resource/`, `docs/`), unused assets cleaned, and **App Store Connect** creative assets (`Header 5244×2950` + `Search Results 3840×2560`) finalized and approved in `resource/banner/`: `CentSweep/v3`, `Nightwell/v3`, `FilterStudio/v2`, `NoirStudio/v2` (with deterministic Swift renderer `resource/banner/render_banners.swift` and prompt plan `resource/banner/BANNER-PROMPT-PLAN.md`). Currently used for App Store Connect; kept as a planned asset pool for future website integration when requested.

---

## 1. Root Directory Structure
- `index.html` — Main portfolio (6-language `resource/js/i18n.js`, `1080px` burger breakpoint, light/dark themes)
- `resource/` — `assets/`, `css/`, `js/`, `images/` (removed unused `Hakob_profile+smallSize.png`, `about.jpg`)
- `docs/` — `PLAN.md`, `HANDOFF.md`, `Journal.md`, `TEMPLATE.md`
- **App Sites:** `CentSweep/`, `Nightwell/`, `FilterStudio/`, `NoirStudio/`
- **Templates & Reference:** `Project-Template/`, `Project-5/`, `Project-6/`, `Reference Examples Site/`

---

## 2. Cleanup Summary
- **Root (`resource/`):** Removed unused `Hakob_profile+smallSize.png` & `about.jpg`.
- **Deleted `Project-7/`** from git (removed from disk by user).
- **`CentSweep/`:** Removed 6 unused `assets/screenshots/features*.png`, `assets/mockups/masks/`, duplicate `assets/images/`, `x1024_dark.svg`, `LICENSE`. Kept `assets/marketing/link-card-1200x628.png` (used by `og:image`).
- **`Nightwell/`:** Removed unused marketing ad banners (`Landscape/Portrait Banner`, `Link Card`, `Square/Story Post`, `night-well.png`, `qr-code-black.png`) and duplicate `assets/icon/`.
- **`FilterStudio/`:** Removed obsolete `assets/FilterStudio - marketingtools/` placeholders, unused `assets/mockups/`, duplicate `images/app-store-badge.svg` & `images/apple.logo@1x.png`. Updated `privacy/` & `support/` favicon link to `../../resource/assets/favicon.ico`.
- **`NoirStudio/`:** Removed raw unnormalized `images/site media/achievements assets/` (48 files, replaced by `assets/achievements/`), unused `cover.jpg`, duplicate `assets/icons/icon-1024.png`. Kept `assets/app-store-badge.svg` for Phase 2 release.
- **`Project-Template/`, `Project-5/`, `Project-6/`:** Removed unused `images/templatemo-split-*.jpg` and `assets/mockups/`.

---

## 3. Verification
- All production HTML files (`index.html`, `CentSweep/`, `Nightwell/`, `FilterStudio/` + subpages, `NoirStudio/` + subpages): **0 missing links** ✓
- Live server (`http://127.0.0.1:5500/`): `/`, `/resource/css/style.css`, `/resource/js/i18n.js`, `/resource/js/main.js`, `/resource/images/project-4.jpg`, `/FilterStudio/privacy/` → `200 OK` ✓

## 4. Roadmap & Branch Wrap-up
- `dev/MyPortfolio2026_12_New_Noir_Studio` is complete and ready for push/merge to `main`.
- **Upcoming:**
  - Wire live App Store URL, badges/icons, and QR code for **Noir Studio** (`NoirStudio/PLAN.md`, Phase 2) after App Store publication.
  - **App #5:** **Music Player** (replacing `Project-5/`).
  - **App #6:** **QR Ultra Scanner** (replacing `Project-6/`).
  - Both upcoming sites will follow the identical split-screen architecture (`Features`, `Screens`, `Overview`, `About`, `Support`, `Privacy`, 6 languages).
