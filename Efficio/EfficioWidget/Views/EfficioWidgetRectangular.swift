//
//  EfficioWidgetRectangular.swift
//  EfficioWidgetExtension
//
//  Created by hapiharu012 on 2023/10/16.
//

import SwiftUI
import WidgetKit

struct EfficioWidgetRectangular: View {
  let todos: [Todo]

  var body: some View {
    Group {
      if !todos.isEmpty {
        VStack(alignment: .leading, spacing: 4) {
          ForEach(todos.prefix(2), id: \.id) { todo in
            if #available(iOS 17.0, *), let todoID = todo.id?.uuidString {
              Button(intent: TodoToggleIntent(todo: todoID)) {
                rectangularRow(for: todo)
              }
              .buttonStyle(.plain)
            } else {
              rectangularRow(for: todo)
            }
          }
          Spacer(minLength: 0)
        }
      } else {
        EmptyWidget(point: 13)
      }
    }
    .widgetClearBackground()
  }

  private func rectangularRow(for todo: Todo) -> some View {
    let rowColor: Color = todo.state ? .secondary : .primary
    return HStack {
      Image(systemName: todo.state ? "checkmark.circle" : "circle")
        .resizable()
        .scaledToFit()
        .frame(width: 14)
        .foregroundStyle(rowColor)

      Text(todo.name ?? "")
        .font(.custom("HelveticaNeue", size: 13))
        .lineLimit(1)
        .foregroundStyle(rowColor)
        .strikethrough(todo.state, color: rowColor)

      Spacer()
    }
  }
}

// MARK: - PREVIEW
struct EfficioWidgetRectangular_Previews: PreviewProvider {
  static var previews: some View {
    EfficioWidgetEntryView()
      .previewContext(WidgetPreviewContext(family: .accessoryRectangular))
  }
}
