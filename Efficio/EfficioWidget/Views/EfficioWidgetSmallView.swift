//
//  EfficioWidgetSmallView.swift
//  Efficio
//
//  Created by hapuharu012 on 2023/10/06.
//

import SwiftUI
import CoreData
import WidgetKit

struct EfficioWidgetSmallView: View {
  @Environment(\.appTheme) private var theme
  @Environment(\.widgetRenderingMode) private var renderingMode
  let todos: [Todo]

  private var headerColor: Color {
    renderingMode == .fullColor ? theme.palette.onSurface.color : .primary
  }

  var body: some View {
    VStack(alignment: .leading) {
      Text("マイタスク")
        .font(.headline)
        .fontWeight(.bold)
        .foregroundStyle(headerColor)

      if !todos.isEmpty {
        Spacer()
        ForEach(todos.prefix(4), id: \.id) { todo in
          if #available(iOS 17.0, *), let todoID = todo.id?.uuidString {
            Button(intent: TodoToggleIntent(todo: todoID)) {
              SmallWidgetTodoItemView(todo: todo)
            }
            .buttonStyle(.plain)
            .padding(.vertical, 2)
          } else {
            SmallWidgetTodoItemView(todo: todo)
          }
        }
      } else {
        EmptyWidget(point: 13)
          .position(CGPoint(x: 56, y: 50))
      }
    }
    .smallWidgetPaddingSettingsForEachOs()
    .widgetThemeSurfaceBackground()
  }
}
