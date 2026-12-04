//
//  ThemeModel.swift
//  Efficio
//
//  Created by hapiharu012 on 2023/10/15.
//

import SwiftUI

// MARK: - THEME IDENTIFIER

/// 永続化用の整数ID（既存のUserDefaults `"Theme"` キーとの後方互換を維持）
public enum ThemeID: Int, CaseIterable, Identifiable, Codable, Sendable {
  case midnightBlue = 0
  case monotoneMinimal = 1
  case refresh = 2
  case forestCream = 3

  public var id: Int { rawValue }
}

// MARK: - SEMANTIC THEME PALETTE

/// View側がテーマ名やライト／ダークの条件分岐を意識せず、役割（セマンティック名）だけで
/// 配色を指定できるようにするためのカラートークン定義。
public struct ThemePalette: Equatable, Sendable {
  // MARK: Surfaces（面）
  /// 画面全体のベース背景色
  public let background: AdaptiveColor
  /// ベース背景の直上に乗るサブコンテナ色（フィルターバー等）
  public let backgroundElevated: AdaptiveColor
  /// カード・Todo行・テキスト入力欄の背景色
  public let surface: AdaptiveColor
  /// 主要アクションボタン・FAB等の強調面色
  public let accent: AdaptiveColor

  // MARK: Foregrounds（各面上の文字・アイコン色）
  /// `background` / `backgroundElevated` 上の主要文字・ナビゲーションバーアイコン色
  public let onBackground: AdaptiveColor
  /// `background` / `backgroundElevated` 上の補助文字・サマリーラベル色
  public let onBackgroundSubtle: AdaptiveColor
  /// `surface` 上の主要文字・入力テキスト色
  public let onSurface: AdaptiveColor
  /// `surface` 上の補助情報（期日・中低優先度バッジ文字等）
  public let onSurfaceSubtle: AdaptiveColor
  /// `accent` 上の文字・アイコン色（保存ボタン・EmptyViewカード内テキスト等）
  public let onAccent: AdaptiveColor

  // MARK: Semantic Status & Controls（状態・境界線・コントロール）
  /// バッジ枠線やスウォッチ境界線
  public let border: AdaptiveColor
  /// 完了済みタスクの文字・チェックマーク・打ち消し線色
  public let completed: AdaptiveColor
  /// 優先度「高」の強調色（`surface` 上でWCAG AAコントラストを保証）
  public let priorityHigh: AdaptiveColor
  /// 優先度「中」のインジケータ色
  public let priorityMedium: AdaptiveColor
  /// 優先度「低」のインジケータ色
  public let priorityLow: AdaptiveColor
  /// 削除など破壊的アクションのアイコン・強調色（`surface` 上で使用）
  public let destructive: AdaptiveColor
  /// カスタムトグルON時のトラック色
  public let toggleOn: AdaptiveColor
  /// カスタムトグルOFF時のトラック色
  public let toggleOff: AdaptiveColor

  // MARK: UIKit ColorScheme Rules
  /// ナビゲーションバーおよびステータスバーに適用するスキーム規則
  public let barScheme: AdaptiveSchemeRule
  /// `surface` 上に配置されるUIKit系コントロール（Picker / DatePicker / TextField）のスキーム規則
  public let surfaceScheme: AdaptiveSchemeRule
}

// MARK: - APP THEME

/// アプリ全体およびWidget拡張で共有される値型のテーマ定義
public struct AppTheme: Identifiable, Equatable, Sendable {
  public let id: ThemeID
  public let displayName: String
  public let palette: ThemePalette

  public init(id: ThemeID, displayName: String, palette: ThemePalette) {
    self.id = id
    self.displayName = displayName
    self.palette = palette
  }

  /// 優先度値（3=高, 2=中, 1=低）に対応するインジケータカラーを返す（アプリ・Widget共通）
  public func priorityIndicatorColor(for priority: Int16) -> Color {
    switch priority {
    case 3:
      return palette.priorityHigh.color
    case 2:
      return palette.priorityMedium.color
    case 1:
      return palette.priorityLow.color
    default:
      return .clear
    }
  }
}
