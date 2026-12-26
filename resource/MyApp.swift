//
//  File: MyApp.swift
//  Project: AppIconPickerPresentationApps
//  Target: AppIconPickerPresentationApps
//
//  Created by Hakob Ghlijyan on 12/16/26
//  Copyright © 2026 Hakob Ghlijyan. All rights reserved.
//  Confidential and proprietary.
//

import Foundation

// MARK: - My App
/// Все мои приложения из App Store Connect: идентификаторы, название, ссылки.
///
/// Это единственный источник «паспортных» данных приложения. `bundleID` совпадает с `Bundle Identifier`
/// проекта (по нему пикер находит текущее приложение), `appleID` — числовой ID из App Store Connect
/// (по нему строится ссылка на App Store).
///
/// All my apps from App Store Connect: identifiers, name, links.
///
/// This is the single source of an app's "passport" data. `bundleID` equals the project's `Bundle Identifier`
/// (the picker uses it to find the current app), `appleID` is the numeric App Store Connect ID
/// (the App Store link is built from it).
nonisolated enum MyApp: String, CaseIterable, Identifiable, Sendable {

    // MARK: - Cases

    // Порядок объявления = порядок в пикере (и в демо). Новое приложение добавляйте в конец или вставляйте по плану релизов.
    // Declaration order = order in the picker (and the demo). Add a new app at the end, or insert it by the release plan.
    case centSweep
    case nightWell
    case filterStudio
    case noirStudio
    case musicPlayerUltra
    case qrUltraScanner

    // MARK: - Identifiable

    var id: String { bundleID }

    // MARK: - Identity

    /// `Bundle Identifier` приложения. / The app's `Bundle Identifier`.
    var bundleID: String {
        switch self {
        case .centSweep:        "com.hakobghlijyan.BalanceCleanerApp"
        case .nightWell:        "com.hakobghlijyan.NightWellApp"
        case .filterStudio:     "com.hakobghlijyan.FilterStudioApp"
        case .noirStudio:       "com.hakobghlijyan.NoirStudioApp"
        case .musicPlayerUltra: "com.hakobghlijyan.MusicPlayerUltra"
        case .qrUltraScanner:   "com.hakobghlijyan.QRScannerApp"
        }
    }

    /// Числовой Apple ID приложения из App Store Connect. / Numeric Apple ID from App Store Connect.
    var appleID: String {
        switch self {
        case .centSweep:        "6817294857"
        case .nightWell:        "6823939137"
        case .filterStudio:     "6825377434"
        case .noirStudio:       "6825377142"
        case .musicPlayerUltra: "6837655377"
        case .qrUltraScanner:   "6825588456"
        }
    }

    /// Название приложения. / App name.
    var name: String {
        switch self {
        case .centSweep:        "CentSweep"
        case .nightWell:        "Night Well"
        case .filterStudio:     "Filter Studio"
        case .noirStudio:       "Noir Studio"
        case .musicPlayerUltra: "Music Player Ultra"
        case .qrUltraScanner:   "QR Ultra Scanner"
        }
    }

    // MARK: - State

    /// `true`, пока приложение не вышло в App Store. / `true` until the app is released in the App Store.
    var isInDevelopment: Bool {
        switch self {
        case .centSweep, .nightWell, .filterStudio, .noirStudio: false
        case .musicPlayerUltra, .qrUltraScanner: true
        }
    }

    // MARK: - Icon

    /// Имя картинки иконки в `Assets.xcassets`; `nil`, если иконки ещё нет (рисуется заглушка).
    ///
    /// Icon image name in `Assets.xcassets`; `nil` if there is no icon yet (a placeholder is drawn).
    var iconAsset: String? {
        switch self {
        case .centSweep:        "CentSweep"
        case .nightWell:        "NightWell"
        case .filterStudio:     "FilterStudio"
        case .noirStudio:       "NoirStudio"
        case .musicPlayerUltra: "MusicPlayer"
        case .qrUltraScanner:   nil
        }
    }

    /// SF Symbol для заглушки, когда у приложения нет `iconAsset`. / SF Symbol for the placeholder when there is no `iconAsset`.
    var iconSymbol: String {
        switch self {
        case .qrUltraScanner: "qrcode.viewfinder"
        default:              "app.fill"
        }
    }

    // MARK: - Links

    /// Ссылка на приложение в App Store, собранная из Apple ID. / App Store link built from the Apple ID.
    var appStoreURL: URL? {
        URL(string: "https://apps.apple.com/app/id\(appleID)")
    }

    /// Сайт приложения; `nil`, если сайта ещё нет. / The app's website; `nil` if there is none yet.
    var websiteURL: URL? {
        switch self {
        case .centSweep:    URL(string: "https://hakobghlijyan.github.io/CentSweep/")
        case .nightWell:    URL(string: "https://hakobghlijyan.github.io/Nightwell/")
        case .filterStudio: URL(string: "https://hakobghlijyan.github.io/FilterStudio/")
        case .noirStudio:   URL(string: "https://hakobghlijyan.github.io/NoirStudio/")
        default:            nil
        }
    }
}
