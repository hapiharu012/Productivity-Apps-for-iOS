//
//  AdaptiveColor.swift
//  Efficio
//

import SwiftUI
#if canImport(UIKit)
import UIKit
#endif

// MARK: - RGBA VALUE COLOR

/// カラースキーム非依存の純粋なsRGB値モデル。
/// 値型（`Equatable` / `Sendable`）として保持することで、UIColor動的プロバイダのクロージャ比較による
/// SwiftUIの過剰な再描画を防ぎ、Canvas描画や単体テストでのWCAGコントラスト検証を可能にする。
public struct RGBAColor: Equatable, Hashable, Sendable {
  public let red: Double
  public let green: Double
  public let blue: Double
  public let alpha: Double

  public init(red: Double, green: Double, blue: Double, alpha: Double = 1.0) {
    self.red = red
    self.green = green
    self.blue = blue
    self.alpha = alpha
  }

  public init(hex: UInt32, alpha: Double = 1.0) {
    self.red = Double((hex >> 16) & 0xFF) / 255.0
    self.green = Double((hex >> 8) & 0xFF) / 255.0
    self.blue = Double(hex & 0xFF) / 255.0
    self.alpha = alpha
  }

  /// SwiftUIの固定sRGB `Color` へ変換する（`Canvas` 描画等での高速解決用）
  public var color: Color {
    Color(.sRGB, red: red, green: green, blue: blue, opacity: alpha)
  }

  #if canImport(UIKit)
  public var uiColor: UIColor {
    UIColor(red: red, green: green, blue: blue, alpha: alpha)
  }
  #endif

  /// WCAG 2.1 に基づく相対輝度（0.0 = 黒 〜 1.0 = 白）
  public var relativeLuminance: Double {
    func linearize(_ channel: Double) -> Double {
      channel <= 0.03928 ? (channel / 12.92) : pow((channel + 0.055) / 1.055, 2.4)
    }
    return 0.2126 * linearize(red) + 0.7152 * linearize(green) + 0.0722 * linearize(blue)
  }

  /// 別の `RGBAColor` とのWCAGコントラスト比（1.0 〜 21.0）を計算する
  public func contrastRatio(with other: RGBAColor) -> Double {
    let l1 = max(self.relativeLuminance, other.relativeLuminance)
    let l2 = min(self.relativeLuminance, other.relativeLuminance)
    return (l1 + 0.05) / (l2 + 0.05)
  }
}

// MARK: - ADAPTIVE COLOR

/// ライト／ダーク両モードのsRGB値を保持するアダプティブカラー。
public struct AdaptiveColor: Equatable, Hashable, Sendable {
  public let light: RGBAColor
  public let dark: RGBAColor

  public init(light: RGBAColor, dark: RGBAColor) {
    self.light = light
    self.dark = dark
  }

  public init(lightHex: UInt32, darkHex: UInt32, alpha: Double = 1.0) {
    self.light = RGBAColor(hex: lightHex, alpha: alpha)
    self.dark = RGBAColor(hex: darkHex, alpha: alpha)
  }

  public init(universalHex: UInt32, alpha: Double = 1.0) {
    let rgba = RGBAColor(hex: universalHex, alpha: alpha)
    self.light = rgba
    self.dark = rgba
  }

  /// 通常のSwiftUI View向け動的カラー（OSのライト／ダーク切り替えに自動追従）
  public var color: Color {
    #if canImport(UIKit)
    let lightUI = light.uiColor
    let darkUI = dark.uiColor
    return Color(uiColor: UIColor { traits in
      traits.userInterfaceStyle == .dark ? darkUI : lightUI
    })
    #else
    return light.color
    #endif
  }

  /// 指定された `ColorScheme` に対する確定済み `Color` を返す（iOS 16の `Canvas` 描画等で使用）
  public func resolved(for colorScheme: ColorScheme) -> Color {
    rgb(for: colorScheme).color
  }

  /// 指定された `ColorScheme` に対する `RGBAColor` を返す
  public func rgb(for colorScheme: ColorScheme) -> RGBAColor {
    colorScheme == .dark ? dark : light
  }
}

// MARK: - ADAPTIVE SCHEME RULE

/// ナビゲーションバーやUIKitブリッジ部品（SegmentedPicker / DatePicker等）に対して、
/// テーマの背景輝度に応じた適切な `ColorScheme` を解決する規則。
public enum AdaptiveSchemeRule: Equatable, Hashable, Sendable {
  case followSystem
  case alwaysLight
  case alwaysDark

  public func resolve(for systemScheme: ColorScheme) -> ColorScheme {
    switch self {
    case .followSystem:
      return systemScheme
    case .alwaysLight:
      return .light
    case .alwaysDark:
      return .dark
    }
  }
}
