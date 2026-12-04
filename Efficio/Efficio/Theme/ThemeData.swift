//
//  ThemeData.swift
//  Efficio
//
//  Created by hapiharu012 on 2023/10/15.
//

import SwiftUI

// MARK: - THEME CATALOG

/// 定義済みテーマのカタログ。
/// `static let` 定数として保持することで、View再評価時のインスタンス生成コストを抑える。
public enum ThemeCatalog {
  public static let midnightBlue = AppTheme(
    id: .midnightBlue,
    displayName: "ミッドナイトブルー",
    palette: ThemePalette(
      background: AdaptiveColor(universalHex: 0x1E2F42),
      backgroundElevated: AdaptiveColor(lightHex: 0x2B425B, darkHex: 0x283E56),
      surface: AdaptiveColor(lightHex: 0xFEFFFF, darkHex: 0x335071),
      accent: AdaptiveColor(lightHex: 0xE77C27, darkHex: 0xAD5B1A),
      onBackground: AdaptiveColor(universalHex: 0xFFFFFF),
      onBackgroundSubtle: AdaptiveColor(lightHex: 0xD4E2F0, darkHex: 0xC9DAEB),
      onSurface: AdaptiveColor(lightHex: 0x14202E, darkHex: 0xFFFFFF),
      onSurfaceSubtle: AdaptiveColor(lightHex: 0x4A5B6D, darkHex: 0xDCE7F3),
      onAccent: AdaptiveColor(lightHex: 0x111B27, darkHex: 0xFFFFFF),
      border: AdaptiveColor(lightHex: 0x94A3B8, darkHex: 0x7A97B8),
      completed: AdaptiveColor(lightHex: 0x5E6D80, darkHex: 0xB8C9DC),
      priorityHigh: AdaptiveColor(lightHex: 0xC81E1E, darkHex: 0xFFB4AB),
      priorityMedium: AdaptiveColor(lightHex: 0x15803D, darkHex: 0x6EE7B7),
      priorityLow: AdaptiveColor(lightHex: 0x1D4ED8, darkHex: 0x93C5FD),
      destructive: AdaptiveColor(lightHex: 0xC81E1E, darkHex: 0xFFB4AB),
      toggleOn: AdaptiveColor(lightHex: 0x34C759, darkHex: 0x30D158),
      toggleOff: AdaptiveColor(lightHex: 0x8E99A6, darkHex: 0x526A85),
      barScheme: .alwaysDark,
      surfaceScheme: .followSystem
    )
  )

  public static let monotoneMinimal = AppTheme(
    id: .monotoneMinimal,
    displayName: "モノトーンミニマル",
    palette: ThemePalette(
      background: AdaptiveColor(lightHex: 0xD5D5D5, darkHex: 0x000000),
      backgroundElevated: AdaptiveColor(lightHex: 0xC4C4C4, darkHex: 0x1C1C1E),
      surface: AdaptiveColor(lightHex: 0xEAEAEA, darkHex: 0x2C2C2E),
      accent: AdaptiveColor(lightHex: 0x000000, darkHex: 0xE2E2E2),
      onBackground: AdaptiveColor(lightHex: 0x111111, darkHex: 0xF5F5F5),
      onBackgroundSubtle: AdaptiveColor(lightHex: 0x3A3A40, darkHex: 0xA8A8B3),
      onSurface: AdaptiveColor(lightHex: 0x111111, darkHex: 0xF5F5F5),
      onSurfaceSubtle: AdaptiveColor(lightHex: 0x4B5563, darkHex: 0xB8B8C2),
      onAccent: AdaptiveColor(lightHex: 0xFFFFFF, darkHex: 0x111111),
      border: AdaptiveColor(lightHex: 0x8E8E93, darkHex: 0x636366),
      completed: AdaptiveColor(lightHex: 0x52525B, darkHex: 0x9CA3AF),
      priorityHigh: AdaptiveColor(lightHex: 0xB91C1C, darkHex: 0xFF8A80),
      priorityMedium: AdaptiveColor(lightHex: 0x15803D, darkHex: 0x6EE7B7),
      priorityLow: AdaptiveColor(lightHex: 0x1D4ED8, darkHex: 0x93C5FD),
      destructive: AdaptiveColor(lightHex: 0xB91C1C, darkHex: 0xFF8A80),
      toggleOn: AdaptiveColor(lightHex: 0x34C759, darkHex: 0x30D158),
      toggleOff: AdaptiveColor(lightHex: 0x9E9EA6, darkHex: 0x48484A),
      barScheme: .followSystem,
      surfaceScheme: .followSystem
    )
  )

  public static let refresh = AppTheme(
    id: .refresh,
    displayName: "リフレッシュ",
    palette: ThemePalette(
      background: AdaptiveColor(lightHex: 0xD5D5D5, darkHex: 0x484B4E),
      backgroundElevated: AdaptiveColor(lightHex: 0xC4C4C4, darkHex: 0x3A3D40),
      surface: AdaptiveColor(lightHex: 0xFEFFFF, darkHex: 0xA1A1A1),
      accent: AdaptiveColor(lightHex: 0xFDF451, darkHex: 0xB7B13A),
      onBackground: AdaptiveColor(lightHex: 0x111111, darkHex: 0xFFFFFF),
      onBackgroundSubtle: AdaptiveColor(lightHex: 0x3A3A40, darkHex: 0xE2E5E9),
      onSurface: AdaptiveColor(lightHex: 0x111111, darkHex: 0x111111),
      onSurfaceSubtle: AdaptiveColor(lightHex: 0x4B5563, darkHex: 0x262626),
      onAccent: AdaptiveColor(universalHex: 0x141414),
      border: AdaptiveColor(lightHex: 0x94A3B8, darkHex: 0x4B4B4E),
      completed: AdaptiveColor(lightHex: 0x5E6670, darkHex: 0x38383A),
      priorityHigh: AdaptiveColor(lightHex: 0xC81E1E, darkHex: 0x6B0606),
      priorityMedium: AdaptiveColor(lightHex: 0x15803D, darkHex: 0x0F5132),
      priorityLow: AdaptiveColor(lightHex: 0x1D4ED8, darkHex: 0x1E3A8A),
      destructive: AdaptiveColor(lightHex: 0xC81E1E, darkHex: 0x6B0606),
      toggleOn: AdaptiveColor(lightHex: 0x34C759, darkHex: 0x248A3D),
      toggleOff: AdaptiveColor(lightHex: 0x9E9EA6, darkHex: 0x6E6E73),
      barScheme: .followSystem,
      surfaceScheme: .alwaysLight
    )
  )

  public static let forestCream = AppTheme(
    id: .forestCream,
    displayName: "フォレストクリーム",
    palette: ThemePalette(
      background: AdaptiveColor(lightHex: 0x267364, darkHex: 0x153F37),
      backgroundElevated: AdaptiveColor(lightHex: 0x1E5C50, darkHex: 0x1D5248),
      surface: AdaptiveColor(lightHex: 0xF2F2B9, darkHex: 0xB2B287),
      accent: AdaptiveColor(universalHex: 0xF6F5F0),
      onBackground: AdaptiveColor(universalHex: 0xFFFFFF),
      onBackgroundSubtle: AdaptiveColor(lightHex: 0xE2F2EE, darkHex: 0xCFE8E2),
      onSurface: AdaptiveColor(lightHex: 0x142823, darkHex: 0x10201C),
      onSurfaceSubtle: AdaptiveColor(lightHex: 0x37524B, darkHex: 0x243B35),
      onAccent: AdaptiveColor(universalHex: 0x153F37),
      border: AdaptiveColor(lightHex: 0x7B948B, darkHex: 0x526962),
      completed: AdaptiveColor(lightHex: 0x526660, darkHex: 0x334742),
      priorityHigh: AdaptiveColor(lightHex: 0xB91C1C, darkHex: 0x7A0E0E),
      priorityMedium: AdaptiveColor(lightHex: 0x166534, darkHex: 0x14532D),
      priorityLow: AdaptiveColor(lightHex: 0x1E40AF, darkHex: 0x1E3A8A),
      destructive: AdaptiveColor(lightHex: 0xB91C1C, darkHex: 0x7A0E0E),
      toggleOn: AdaptiveColor(lightHex: 0x34C759, darkHex: 0x30D158),
      toggleOff: AdaptiveColor(lightHex: 0x8BA8A0, darkHex: 0x496E65),
      barScheme: .alwaysDark,
      surfaceScheme: .alwaysLight
    )
  )

  public static let allThemes: [AppTheme] = [
    midnightBlue,
    monotoneMinimal,
    refresh,
    forestCream
  ]

  public static func theme(for id: ThemeID) -> AppTheme {
    switch id {
    case .midnightBlue:
      return midnightBlue
    case .monotoneMinimal:
      return monotoneMinimal
    case .refresh:
      return refresh
    case .forestCream:
      return forestCream
    }
  }
}
