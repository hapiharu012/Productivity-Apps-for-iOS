//
//  File.swift
//  Efficio
//
//  Created by hapiharu012 on 2023/10/06.
//

import SwiftUI
import WidgetKit

struct EmptyWidget: View {
  var point: CGFloat
  @Environment(\.appTheme) private var theme
  @Environment(\.widgetRenderingMode) private var renderingMode

  private var messageColor: Color {
    renderingMode == .fullColor ? theme.palette.onSurfaceSubtle.color : .secondary
  }

  var body: some View {
    Text("全てのタスクが完了しました。")
      .font(.system(size: point, weight: .light, design: .default))
      .foregroundStyle(messageColor)
      .frame(maxWidth: .infinity, maxHeight: .infinity)
  }
}

// MARK: - PREVIEW
struct EmptyWidget_Previews: PreviewProvider {
  static var previews: some View {
    EmptyWidget(point: 10)
      .environment(\.appTheme, ThemeCatalog.midnightBlue)
  }
}
