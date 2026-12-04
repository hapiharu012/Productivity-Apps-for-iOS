//
//  TodoItemView.swift
//  Efficio
//
//  Created by hapiharu012 on 2023/09/25.
//

import SwiftUI

struct TodoItemView: View {
  // MARK: - PROPERTIES

  @ObservedObject var todoModel: TodoViewModel
  @ObservedObject var todo: Todo
  @Environment(\.appTheme) private var theme

  let calendar = Calendar.current

  private var isHighPriority: Bool {
    todo.wrappedPriority == 3
  }

  private var primaryItemColor: Color {
    if todo.state {
      return theme.palette.completed.color
    }
    return isHighPriority ? theme.palette.priorityHigh.color : theme.palette.onSurface.color
  }

  private var secondaryItemColor: Color {
    if todo.state {
      return theme.palette.completed.color
    }
    return isHighPriority ? theme.palette.priorityHigh.color : theme.palette.onSurfaceSubtle.color
  }

  private var badgeBorderColor: Color {
    if todo.state {
      return theme.palette.completed.color
    }
    return isHighPriority ? theme.palette.priorityHigh.color : theme.palette.border.color
  }

  // MARK: - BODY

  var body: some View {
    HStack {
      // MARK: - CHECKMARK
      Image(systemName: todo.state ? "checkmark.circle" : "circle")
        .resizable()
        .scaledToFit()
        .frame(width: 20, height: 20)
        .foregroundStyle(primaryItemColor)
        .onTapGesture {
          todoModel.toggleTodoState(for: todo)
          UIImpactFeedbackGenerator(style: .medium).impactOccurred()
        }

      // MARK: - TODO NAME
      Text(todo.wrappedName)
        .font(.custom("HelveticaNeue", size: 15)).bold()
        .foregroundStyle(primaryItemColor)
        .strikethrough(todo.state, color: theme.palette.completed.color)
        .offset(x: 10)

      Spacer()

      // MARK: - DEADLINE
      if todo.deadline_date != nil || todo.deadline_time != nil {
        VStack(alignment: .leading) {
          if let deadlineDate = todo.deadline_date {
            HStack {
              Image(systemName: "calendar")
              Text(calendar.formatDateAndOptimization(date: deadlineDate))
            }
          }
          if let deadlineTime = todo.deadline_time {
            HStack {
              Image(systemName: "clock")
              Text(calendar.formatTime(date: deadlineTime))
            }
          } else {
            HStack {
              Image(systemName: "clock")
              Text("00時00分")
            }
            .hidden()
          }
        }
        .font(.custom("HelveticaNeue", size: 11))
        .foregroundStyle(secondaryItemColor)
      }

      // MARK: - PRIORITY
      if todo.priority != 0 {
        Text(PriorityUtils.priorityText(for: todo.priority))
          .font(.footnote)
          .foregroundStyle(secondaryItemColor)
          .padding(3)
          .frame(minWidth: 62)
          .overlay(
            Capsule()
              .stroke(badgeBorderColor, lineWidth: 0.85)
          )
      } else {
        Text(PriorityUtils.priorityText(for: todo.priority))
          .font(.footnote)
          .padding(3)
          .frame(minWidth: 62)
          .hidden()
      }
    }
    .background(.clear)
    .contentShape(Rectangle())
    .onTapGesture {
      todoModel.editTodo(todo: todo)
    }
  }
}
