//
//  EfficioWidgetMediumView.swift
//  Efficio
//
//  Created by hapiharu012 on 2023/10/06.
//

import SwiftUI
import WidgetKit
import CoreData

let calendar = Calendar.current

struct EfficioWidgetMediumView: View {
  @Environment(\.appTheme) private var theme
  @Environment(\.widgetRenderingMode) private var renderingMode
  let todos: [Todo]

  private var isFullColor: Bool {
    renderingMode == .fullColor
  }

  private var titleColor: Color {
    isFullColor ? theme.palette.onSurface.color : .primary
  }

  private var subtitleColor: Color {
    isFullColor ? theme.palette.onSurfaceSubtle.color : .secondary
  }

  private var quickAddBackgroundColor: Color {
    isFullColor ? theme.palette.accent.color : .white.opacity(0.2)
  }

  private var quickAddIconColor: Color {
    isFullColor ? theme.palette.onAccent.color : .primary
  }

  // MARK: - BODY

  var body: some View {
    GeometryReader { geometry in
      HStack(spacing: geometry.size.width / 35) {
        VStack(alignment: .leading) {
          Text("マイタスク")
            .font(.system(size: 22, weight: .bold, design: .default))
            .foregroundStyle(titleColor)

          HStack {
            Text(calendar.formatDateTitleDay(Date()))
              .font(.system(size: 22))
            VStack(alignment: .leading) {
              Text(calendar.formatDateTitleDayOfWeek(Date()))
                .font(.system(size: 10))
              Text(String(calendar.SameDayNum(todos: todos)) + "件")
                .font(.system(size: 10))
            }
          }
          .foregroundStyle(subtitleColor)

          Spacer()

          Link(destination: URL(string: "addTodo://")!) {
            Circle()
              .fill(quickAddBackgroundColor)
              .overlay(
                Circle()
                  .strokeBorder(theme.palette.border.color.opacity(isFullColor ? 0.3 : 0), lineWidth: 1)
              )
              .shadow(color: .black.opacity(0.14), radius: 2, y: 1)
              .frame(width: 54, height: 55)
              .overlay(
                Image(systemName: "note.text.badge.plus")
                  .resizable()
                  .foregroundStyle(quickAddIconColor)
                  .scaledToFit()
                  .frame(width: 42)
                  .offset(x: 3, y: 1)
              )
          }
        }

        Spacer()

        VStack(alignment: .leading, spacing: 19) {
          if !todos.isEmpty {
            ForEach(todos.prefix(4), id: \.id) { todo in
              if #available(iOS 17.0, *), let todoID = todo.id?.uuidString {
                Button(intent: TodoToggleIntent(todo: todoID)) {
                  MediumWidgetTodoItemView(todo: todo)
                }
                .buttonStyle(.plain)
              } else {
                MediumWidgetTodoItemView(todo: todo)
              }
            }
          } else {
            Spacer()
            EmptyWidget(point: 17)
          }
        }
      }
    }
    .widgetThemeSurfaceBackground()
    .mediumWidgetPaddingSettingsForEachOs()
  }
}

// MARK: - PREVIEW
struct EfficioWidgetMediumView_Previews: PreviewProvider {
  static var previews: some View {
    let context = PersistenceController.preview.container.viewContext
    let dummyTodos = Utility.createDummyTodos(context: context)

    return EfficioWidgetMediumView(todos: dummyTodos)
      .environment(\.managedObjectContext, context)
      .environment(\.appTheme, ThemeCatalog.midnightBlue)
      .previewContext(WidgetPreviewContext(family: .systemMedium))
  }
}
