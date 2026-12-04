//
//  ViewExtension.swift
//  Efficio
//
//  Created by hapiharu012 on 2023/10/18.
//

import SwiftUI
import WidgetKit

private struct WidgetThemeSurfaceBackgroundModifier: ViewModifier {
  @Environment(\.appTheme) private var theme
  @Environment(\.widgetRenderingMode) private var renderingMode

  func body(content: Content) -> some View {
    content.widgetBackground(
      Group {
        if renderingMode == .fullColor {
          theme.palette.surface.color
        } else {
          Color.clear
        }
      }
    )
  }
}

extension View {
  @ViewBuilder
  func widgetBackground(_ backgroundView: some View) -> some View {
    if #available(iOSApplicationExtension 17.0, *) {
      containerBackground(for: .widget) {
        backgroundView
      }
    } else {
      background(backgroundView)
    }
  }

  /// ホーム画面ウィジェット用：フルカラー時はテーマの `surface` 色を適用し、
  /// ティント／Vibrantモード時はシステムのレンダリングに委ねる。
  func widgetThemeSurfaceBackground() -> some View {
    modifier(WidgetThemeSurfaceBackgroundModifier())
  }

  /// ロック画面アクセサリウィジェット用：透明背景を適用する。
  func widgetClearBackground() -> some View {
    widgetBackground(Color.clear)
  }

  // MARK: - PADDING SETTINGS FOR EACH OS

  @ViewBuilder
  func mediumWidgetPaddingSettingsForEachOs() -> some View {
    if #available(iOS 17.0, *) {
      self.padding(-2)
    } else {
      self.padding(.all, 10)
    }
  }

  @ViewBuilder
  func smallWidgetPaddingSettingsForEachOs() -> some View {
    if #available(iOS 17.0, *) {
      self.padding(0)
    } else {
      self.padding(15)
    }
  }
}
