//
//  ThemeArchitectureTests.swift
//  EfficioTodoTest
//

import XCTest
import SwiftUI
@testable import Efficio

final class ThemeArchitectureTests: XCTestCase {

  // MARK: - Catalog Integrity

  func testAllThemeIDsAreRegisteredInCatalog() {
    XCTAssertEqual(
      ThemeCatalog.allThemes.map(\.id),
      ThemeID.allCases,
      "ThemeCatalog.allThemes は ThemeID.allCases と順序・網羅性が一致している必要があります"
    )
  }

  func testValueSemanticsEquality() {
    for id in ThemeID.allCases {
      let lhs = ThemeCatalog.theme(for: id)
      let rhs = ThemeCatalog.theme(for: id)
      XCTAssertEqual(lhs, rhs)
    }
    XCTAssertNotEqual(ThemeCatalog.midnightBlue, ThemeCatalog.forestCream)
  }

  // MARK: - WCAG Contrast Verification

  /// すべてのテーマ × Light/Dark 両モードにおいて、テキスト・アイコンと背景面の組み合わせが
  /// WCAG AA 基準（通常テキスト 4.5:1 以上、UIインジケータ 3.0:1 以上）を満たすことを自動検証する。
  /// 今後新しいテーマを追加した際も、視認性破綻を機械的に検出できる。
  func testWCAGContrastAcrossAllThemesAndSchemes() {
    let schemes: [(name: String, value: ColorScheme)] = [
      ("Light", .light),
      ("Dark", .dark)
    ]

    for theme in ThemeCatalog.allThemes {
      let p = theme.palette
      for scheme in schemes {
        let context = "[\(theme.displayName) - \(scheme.name)]"

        let bg = p.background.rgb(for: scheme.value)
        let bgElevated = p.backgroundElevated.rgb(for: scheme.value)
        let surface = p.surface.rgb(for: scheme.value)
        let accent = p.accent.rgb(for: scheme.value)

        // Text / Icons on background & elevated containers (WCAG AA >= 4.5:1)
        XCTAssertGreaterThanOrEqual(
          p.onBackground.rgb(for: scheme.value).contrastRatio(with: bg),
          4.5,
          "\(context) onBackground vs background のコントラスト不足"
        )
        XCTAssertGreaterThanOrEqual(
          p.onBackground.rgb(for: scheme.value).contrastRatio(with: bgElevated),
          4.5,
          "\(context) onBackground vs backgroundElevated のコントラスト不足"
        )
        XCTAssertGreaterThanOrEqual(
          p.onBackgroundSubtle.rgb(for: scheme.value).contrastRatio(with: bg),
          4.5,
          "\(context) onBackgroundSubtle vs background のコントラスト不足"
        )
        XCTAssertGreaterThanOrEqual(
          p.onBackgroundSubtle.rgb(for: scheme.value).contrastRatio(with: bgElevated),
          4.5,
          "\(context) onBackgroundSubtle vs backgroundElevated のコントラスト不足"
        )

        // Text / Metadata / Status on surface cards (WCAG AA >= 4.5:1)
        XCTAssertGreaterThanOrEqual(
          p.onSurface.rgb(for: scheme.value).contrastRatio(with: surface),
          4.5,
          "\(context) onSurface vs surface のコントラスト不足"
        )
        XCTAssertGreaterThanOrEqual(
          p.onSurfaceSubtle.rgb(for: scheme.value).contrastRatio(with: surface),
          4.5,
          "\(context) onSurfaceSubtle vs surface のコントラスト不足"
        )
        XCTAssertGreaterThanOrEqual(
          p.completed.rgb(for: scheme.value).contrastRatio(with: surface),
          4.5,
          "\(context) completed vs surface のコントラスト不足"
        )
        XCTAssertGreaterThanOrEqual(
          p.priorityHigh.rgb(for: scheme.value).contrastRatio(with: surface),
          4.5,
          "\(context) priorityHigh vs surface のコントラスト不足"
        )
        XCTAssertGreaterThanOrEqual(
          p.destructive.rgb(for: scheme.value).contrastRatio(with: surface),
          4.5,
          "\(context) destructive vs surface のコントラスト不足"
        )

        // Primary action text on accent button / card (WCAG AA >= 4.5:1)
        XCTAssertGreaterThanOrEqual(
          p.onAccent.rgb(for: scheme.value).contrastRatio(with: accent),
          4.5,
          "\(context) onAccent vs accent のコントラスト不足"
        )

        // Non-text priority indicator dots on surface (WCAG 1.4.11 >= 3.0:1)
        XCTAssertGreaterThanOrEqual(
          p.priorityMedium.rgb(for: scheme.value).contrastRatio(with: surface),
          3.0,
          "\(context) priorityMedium vs surface のコントラスト不足"
        )
        XCTAssertGreaterThanOrEqual(
          p.priorityLow.rgb(for: scheme.value).contrastRatio(with: surface),
          3.0,
          "\(context) priorityLow vs surface のコントラスト不足"
        )
      }
    }
  }

  // MARK: - UIKit Scheme Rule Resolution

  func testAdaptiveSchemeRulesMatchSurfaceAndBarBrightness() {
    for theme in ThemeCatalog.allThemes {
      for systemScheme in [ColorScheme.light, ColorScheme.dark] {
        let resolvedBar = theme.palette.barScheme.resolve(for: systemScheme)
        let bgLuminance = theme.palette.background.rgb(for: systemScheme).relativeLuminance
        if bgLuminance < 0.2 {
          XCTAssertEqual(
            resolvedBar,
            .dark,
            "\(theme.displayName) (\(systemScheme)) は暗い背景のためステータスバーは .dark であるべきです"
          )
        } else {
          XCTAssertEqual(
            resolvedBar,
            .light,
            "\(theme.displayName) (\(systemScheme)) は明るい背景のためステータスバーは .light であるべきです"
          )
        }

        let resolvedSurface = theme.palette.surfaceScheme.resolve(for: systemScheme)
        let surfaceLuminance = theme.palette.surface.rgb(for: systemScheme).relativeLuminance
        if surfaceLuminance < 0.25 {
          XCTAssertEqual(
            resolvedSurface,
            .dark,
            "\(theme.displayName) (\(systemScheme)) は暗いsurfaceのためUIKitコントロールは .dark であるべきです"
          )
        } else {
          XCTAssertEqual(
            resolvedSurface,
            .light,
            "\(theme.displayName) (\(systemScheme)) は明るいsurfaceのためUIKitコントロールは .light であるべきです"
          )
        }
      }
    }
  }

  // MARK: - App Group Migration & Read-Only Safety

  func testMigrationTransfersLegacyThemeAndRunsOnlyOnce() {
    let legacySuite = "test.legacy.\(UUID().uuidString)"
    let groupSuite = "test.group.\(UUID().uuidString)"
    let legacyDefaults = UserDefaults(suiteName: legacySuite)!
    let groupDefaults = UserDefaults(suiteName: groupSuite)!
    defer {
      legacyDefaults.removePersistentDomain(forName: legacySuite)
      groupDefaults.removePersistentDomain(forName: groupSuite)
    }

    legacyDefaults.set(ThemeID.forestCream.rawValue, forKey: ThemeStorage.themeKey)

    ThemeStorage.migrateIfNeeded(legacyDefaults: legacyDefaults, groupDefaults: groupDefaults)
    XCTAssertEqual(ThemeStorage.currentThemeID(from: groupDefaults), .forestCream)

    // 移行後にユーザーが 0（midnightBlue）へ変更しても、次回起動時に旧設定で上書きされないことを確認
    groupDefaults.set(ThemeID.midnightBlue.rawValue, forKey: ThemeStorage.themeKey)
    ThemeStorage.migrateIfNeeded(legacyDefaults: legacyDefaults, groupDefaults: groupDefaults)
    XCTAssertEqual(ThemeStorage.currentThemeID(from: groupDefaults), .midnightBlue)
  }

  func testMigrationDistinguishesUnsetFromZeroAndHandlesInvalidRawValue() {
    let legacySuite = "test.legacy.zero.\(UUID().uuidString)"
    let groupSuite = "test.group.zero.\(UUID().uuidString)"
    let legacyDefaults = UserDefaults(suiteName: legacySuite)!
    let groupDefaults = UserDefaults(suiteName: groupSuite)!
    defer {
      legacyDefaults.removePersistentDomain(forName: legacySuite)
      groupDefaults.removePersistentDomain(forName: groupSuite)
    }

    // Widget側からの読み取りがUserDefaultsへ書き込み副作用を持たないことを確認
    XCTAssertEqual(ThemeStorage.currentThemeID(from: groupDefaults), .midnightBlue)
    XCTAssertNil(groupDefaults.object(forKey: ThemeStorage.themeKey))

    // 不正値（範囲外ID）が入っている場合でもクラッシュせず .midnightBlue にフォールバックする
    legacyDefaults.set(999, forKey: ThemeStorage.themeKey)
    ThemeStorage.migrateIfNeeded(legacyDefaults: legacyDefaults, groupDefaults: groupDefaults)
    XCTAssertEqual(ThemeStorage.currentThemeID(from: groupDefaults), .midnightBlue)
  }
}
