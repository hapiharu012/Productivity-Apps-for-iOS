//
//  ThemeStorage.swift
//  Efficio
//

import Foundation
import WidgetKit

// MARK: - THEME STORAGE & APP GROUP SYNC

/// メインアプリとWidget拡張間でテーマ設定を安全に共有・移行するストレージ層。
public enum ThemeStorage {
  public static let appGroupID = "group.hapiharu012.Efficio.app"
  public static let themeKey = "Theme"
  public static let widgetKind = "EfficioWidget"
  private static let migrationKey = "DidMigrateThemeToAppGroup_v1"

  /// App Group共有の `UserDefaults`（テスト環境等で未構成の場合は `.standard` にフォールバック）
  public static let sharedDefaults: UserDefaults =
    UserDefaults(suiteName: appGroupID) ?? .standard

  /// 旧 `UserDefaults.standard` から App Group `UserDefaults` へ一度だけ片方向マイグレーションを行う。
  ///
  /// - Important: Widget拡張がアップデート直後に先行起動してデフォルト値を書き込むことによる
  ///   既存設定の消失を防ぐため、このメソッドは **メインアプリ起動時のみ** 呼び出し、
  ///   Widget拡張からは呼び出さない（Widget側は常にRead-Only）。
  public static func migrateIfNeeded(
    legacyDefaults: UserDefaults = .standard,
    groupDefaults: UserDefaults? = UserDefaults(suiteName: appGroupID)
  ) {
    guard let groupDefaults,
          !groupDefaults.bool(forKey: migrationKey) else {
      return
    }

    // integer(forKey:) は未保存時も 0（midnightBlue）を返すため、object(forKey:) で存在判定を行う
    if groupDefaults.object(forKey: themeKey) == nil,
       let legacyRaw = legacyDefaults.object(forKey: themeKey) as? Int {
      let migratedID = ThemeID(rawValue: legacyRaw) ?? .midnightBlue
      groupDefaults.set(migratedID.rawValue, forKey: themeKey)
    }

    groupDefaults.set(true, forKey: migrationKey)
  }

  /// 保存されている `ThemeID` を型安全に読み取る（未設定・不正値の場合は `.midnightBlue`）
  public static func currentThemeID(from defaults: UserDefaults = sharedDefaults) -> ThemeID {
    guard let rawValue = defaults.object(forKey: themeKey) as? Int,
          let themeID = ThemeID(rawValue: rawValue) else {
      return .midnightBlue
    }
    return themeID
  }

  /// 現在選択されている `AppTheme` を取得する（副作用なし・WidgetのTimelineProviderから利用可能）
  public static func currentTheme(from defaults: UserDefaults = sharedDefaults) -> AppTheme {
    ThemeCatalog.theme(for: currentThemeID(from: defaults))
  }

  /// テーマ変更時にWidgetのタイムラインを更新する
  public static func reloadWidgets() {
    WidgetCenter.shared.reloadTimelines(ofKind: widgetKind)
  }
}
