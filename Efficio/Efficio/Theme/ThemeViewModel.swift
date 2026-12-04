//
//  ThemeViewModel.swift
//  Efficio
//
//  Created by hapiharu012 on 2023/10/15.
//

import SwiftUI

// MARK: - ENVIRONMENT KEY

private struct AppThemeEnvironmentKey: EnvironmentKey {
  static let defaultValue: AppTheme = ThemeCatalog.midnightBlue
}

public extension EnvironmentValues {
  /// 現在のアプリテーマ（値型）。
  /// `defaultValue` が保証されているため、`.sheet`・Xcode Preview・Widget拡張のいずれでも
  /// ランタイムクラッシュを起こさず、テーマが実際に変化した時のみ差分再描画が行われる。
  var appTheme: AppTheme {
    get { self[AppThemeEnvironmentKey.self] }
    set { self[AppThemeEnvironmentKey.self] = newValue }
  }
}

// MARK: - ROOT THEME MODIFIER

/// アプリのルート（`WindowGroup`）に適用し、App Groupの `@AppStorage` と `EnvironmentValues.appTheme` を同期させるModifier。
private struct AppThemeRootModifier: ViewModifier {
  @AppStorage(ThemeStorage.themeKey, store: ThemeStorage.sharedDefaults)
  private var themeRawValue: Int = ThemeID.midnightBlue.rawValue

  private var resolvedTheme: AppTheme {
    let id = ThemeID(rawValue: themeRawValue) ?? .midnightBlue
    return ThemeCatalog.theme(for: id)
  }

  func body(content: Content) -> some View {
    let theme = resolvedTheme
    content
      .environment(\.appTheme, theme)
      .tint(theme.palette.accent.color)
      .onChange(of: themeRawValue) { _ in
        ThemeStorage.reloadWidgets()
      }
  }
}

public extension View {
  /// ルートViewにテーマ環境を注入し、変更時のWidgetタイムライン同期を有効化する
  func applyAppThemeRoot() -> some View {
    modifier(AppThemeRootModifier())
  }
}
