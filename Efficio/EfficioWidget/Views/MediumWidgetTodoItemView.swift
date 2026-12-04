//
//  MediumWidgetTodoItemView.swift
//  EfficioWidgetExtension
//
//  Created by hapiharu012 on 2023/10/30.
//

import SwiftUI
import WidgetKit

struct MediumWidgetTodoItemView: View {
  @ObservedObject var todo: Todo
  @Environment(\.appTheme) private var theme
  @Environment(\.widgetRenderingMode) private var renderingMode

  private var isFullColor: Bool {
    renderingMode == .fullColor
  }

  private var primaryItemColor: Color {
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

  private var deadlineColor: Color {
    guard isFullColor else {
      return .secondary
    }
    if todo.state {
      return theme.palette.completed.color
    }
    return Utility.determiningPriority(priority: todo.priority)
      ? theme.palette.priorityHigh.color
      : theme.palette.onSurfaceSubtle.color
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
        .foregroundStyle(primaryItemColor)

      Text(todo.name ?? "Unknown")
        .font(.custom("HelveticaNeue", size: 12))
        .lineLimit(1)
        .foregroundStyle(primaryItemColor)
        .strikethrough(todo.state, color: primaryItemColor)

      Spacer()

      Text(calendar.formatDate(todo.deadline_date))
        .font(.custom("HelveticaNeue", size: 10))
        .lineLimit(1)
        .foregroundStyle(deadlineColor)

      Circle()
        .frame(width: 7, height: 12, alignment: .center)
        .foregroundStyle(indicatorColor)
    }
  }
}
