//
//  EfficioWidgetCircular.swift
//  EfficioWidgetExtension
//
//  Created by hapiharu012 on 2023/10/17.
//

import SwiftUI
import WidgetKit

struct EfficioWidgetCircular: View {
  var body: some View {
    Link(destination: URL(string: "addTodo://")!) {
      ZStack {
        AccessoryWidgetBackground()
        Image(systemName: "note.text.badge.plus")
          .resizable()
          .scaledToFit()
          .frame(width: 28)
          .foregroundStyle(.primary)
          .offset(x: 2, y: 0)
      }
    }
    .widgetClearBackground()
  }
}

// MARK: - PREVIEW
struct EfficioWidgetCircular_Previews: PreviewProvider {
  static var previews: some View {
    EfficioWidgetEntryView()
      .previewContext(WidgetPreviewContext(family: .accessoryCircular))
  }
}
