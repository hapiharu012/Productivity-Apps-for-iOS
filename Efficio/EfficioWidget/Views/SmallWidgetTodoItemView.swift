//
//  SmallWidgetTodoItemView.swift
//  EfficioWidgetExtension
//
//  Created by hapiharu012 on 2023/10/30.
//

import SwiftUI
import WidgetKit

struct SmallWidgetTodoItemView: View {
  @ObservedObject var todo: Todo
  @Environment(\.appTheme) private var theme
  @Environment(\.widgetRenderingMode) private var renderingMode

  private var isFullColor: Bool {
    renderingMode == .fullColor
  }

  private var itemForegroundColor: Color {
    guard isFullColor else {
      return todo.state ? .secondary : .primary
    }
    if todo.state {
      return theme.palette.completed.color
    }
    return Utility.determiningPriority(priority: todo.priority)
      ? theme.palette.priorityHigh.color
      : theme.palette.onSurface.color
  }

  private var indicatorColor: Color {
    guard isFullColor else {
      return todo.priority == 0 ? .clear : .secondary
    }
    return theme.priorityIndicatorColor(for: todo.priority)
  }

  var body: some View {
    HStack {
      Image(systemName: todo.state ? "checkmark.circle" : "circle")
        .resizable()
        .scaledToFit()
        .frame(width: 12)
        .foregroundStyle(itemForegroundColor)

      Text(todo.name ?? "")
        .font(.custom("HelveticaNeue", size: 12))
        .lineLimit(1)
        .foregroundStyle(itemForegroundColor)
        .strikethrough(todo.state, color: itemForegroundColor)

      Spacer()

      Circle()
        .frame(width: 6, height: 12, alignment: .center)
        .foregroundStyle(indicatorColor)
    }
  }
}
