//
//  FilterDropdownView.swift
//  Efficio
//
//  Filter dropdown component based on Figma design
//

import SwiftUI

struct FilterDropdownView: View {
  @ObservedObject var todoModel: TodoViewModel
  @Environment(\.appTheme) private var theme
  @Environment(\.colorScheme) private var colorScheme
  @State private var autoCloseTask: DispatchWorkItem?

  private enum Constants {
    static let horizontalPadding: CGFloat = 20
    static let headerHeight: CGFloat = 36
    static let headerCornerRadius: CGFloat = 18
    static let sectionSpacing: CGFloat = 12
    static let sectionLabelFontSize: CGFloat = 12
    static let itemHeight: CGFloat = 33
    static let itemCornerRadius: CGFloat = 10
    static let checkmarkSize: CGFloat = 16
  }

  private var resolvedSurfaceScheme: ColorScheme {
    theme.palette.surfaceScheme.resolve(for: colorScheme)
  }

  var body: some View {
    VStack(spacing: 0) {
      Button(action: {
        withAnimation(.easeInOut(duration: 0.3)) {
          todoModel.isFilterExpanded.toggle()
        }
      }) {
        HStack {
          Text(filterSummary)
            .font(.system(size: 14))
            .foregroundStyle(theme.palette.onBackgroundSubtle.color)

          Spacer()

          Image(systemName: "chevron.down")
            .font(.system(size: 12))
            .foregroundStyle(theme.palette.onBackgroundSubtle.color)
            .rotationEffect(.degrees(todoModel.isFilterExpanded ? 180 : 0))
        }
        .padding(.horizontal, 16)
        .frame(height: Constants.headerHeight)
        .background(
          RoundedRectangle(cornerRadius: Constants.headerCornerRadius)
            .fill(theme.palette.backgroundElevated.color)
        )
      }
      .padding(.horizontal, Constants.horizontalPadding)

      if todoModel.isFilterExpanded {
        VStack(spacing: Constants.sectionSpacing) {
          displaySection
          sortBySection
          sortOrderSection
        }
        .padding(.horizontal, Constants.horizontalPadding)
        .padding(.top, 12)
        .transition(.opacity.combined(with: .move(edge: .top)))
      }
    }
    .padding(.vertical, 8)
    .background(theme.palette.background.color)
  }

  // MARK: - Helper Functions

  private func scheduleAutoClose() {
    autoCloseTask?.cancel()

    let task = DispatchWorkItem {
      withAnimation(.easeInOut(duration: 0.3)) {
        todoModel.isFilterExpanded = false
      }
    }
    autoCloseTask = task
    DispatchQueue.main.asyncAfter(deadline: .now() + 3.0, execute: task)
  }

  // MARK: - Filter Summary
  private var filterSummary: String {
    let sortText = todoModel.sortBy.rawValue
    let orderText = sortOrderText(for: todoModel.sortOrder)
    let countText = "\(todoModel.filteredTodos.count)件"
    let displayText = todoModel.showCompleted ? "完了タスク表示" : "完了タスク非表示"

    return "\(sortText) · \(orderText) · \(countText) · \(displayText)"
  }

  // MARK: - Display Section
  private var displaySection: some View {
    VStack(alignment: .leading, spacing: 8) {
      Text("表示")
        .font(.system(size: Constants.sectionLabelFontSize))
        .foregroundStyle(theme.palette.onBackground.color)
        .padding(.leading, 4)

      Button(action: {
        todoModel.showCompleted.toggle()
        scheduleAutoClose()
      }) {
        HStack {
          Image(systemName: todoModel.showCompleted ? "eye" : "eye.slash")
            .font(.system(size: Constants.checkmarkSize))
            .foregroundStyle(displayButtonForegroundColor)

          Text(todoModel.showCompleted ? "完了タスク表示" : "完了タスク非表示")
            .font(.system(size: 14))
            .foregroundStyle(displayButtonForegroundColor)

          Spacer()

          Text("\(completedCount)")
            .font(.system(size: 12))
            .foregroundStyle(displayButtonSubtleForegroundColor)
        }
        .padding(.horizontal, 16)
        .frame(height: Constants.itemHeight)
        .background(
          RoundedRectangle(cornerRadius: Constants.itemCornerRadius)
            .fill(displayButtonBackgroundColor)
        )
      }
    }
  }

  // MARK: - Sort By Section
  private var sortBySection: some View {
    VStack(alignment: .leading, spacing: 8) {
      Text("並び替え基準")
        .font(.system(size: Constants.sectionLabelFontSize))
        .foregroundStyle(theme.palette.onBackground.color)
        .padding(.leading, 4)

      Picker("", selection: $todoModel.sortBy) {
        ForEach(TodoViewModel.SortCriteria.allCases, id: \.self) { criteria in
          Text(criteria.rawValue)
            .tag(criteria)
        }
      }
      .pickerStyle(.segmented)
      .background(theme.palette.surface.color)
      .cornerRadius(9)
      .environment(\.colorScheme, resolvedSurfaceScheme)
      .onChange(of: todoModel.sortBy) { _ in
        scheduleAutoClose()
      }
    }
  }

  // MARK: - Sort Order Section
  private var sortOrderSection: some View {
    VStack(alignment: .leading, spacing: 8) {
      Text("並び順")
        .font(.system(size: Constants.sectionLabelFontSize))
        .foregroundStyle(theme.palette.onBackground.color)
        .padding(.leading, 4)

      Picker("", selection: $todoModel.sortOrder) {
        ForEach(TodoViewModel.SortOrder.allCases, id: \.self) { order in
          Text(sortOrderText(for: order))
            .tag(order)
        }
      }
      .pickerStyle(.segmented)
      .background(theme.palette.surface.color)
      .cornerRadius(9)
      .environment(\.colorScheme, resolvedSurfaceScheme)
      .onChange(of: todoModel.sortOrder) { _ in
        scheduleAutoClose()
      }
    }
  }

  // MARK: - Computed Properties
  private var completedCount: Int {
    todoModel.todos.filter { $0.state }.count
  }

  private var displayButtonForegroundColor: Color {
    todoModel.showCompleted ? theme.palette.onAccent.color : theme.palette.onBackground.color
  }

  private var displayButtonSubtleForegroundColor: Color {
    todoModel.showCompleted ? theme.palette.onAccent.color.opacity(0.75) : theme.palette.onBackgroundSubtle.color
  }

  private var displayButtonBackgroundColor: Color {
    todoModel.showCompleted ? theme.palette.accent.color : theme.palette.backgroundElevated.color
  }

  private func sortOrderText(for order: TodoViewModel.SortOrder) -> String {
    switch todoModel.sortBy {
    case .priority:
      return order == .ascending ? "高い順" : "低い順"
    case .deadline:
      return order == .ascending ? "早い順" : "遅い順"
    }
  }
}

// MARK: - Preview
struct FilterDropdownView_Previews: PreviewProvider {
  static var previews: some View {
    Group {
      ForEach(ThemeCatalog.allThemes) { previewTheme in
        FilterDropdownView(
          todoModel: TodoViewModel(context: PersistenceController.preview.container.viewContext)
        )
        .environment(\.appTheme, previewTheme)
        .background(previewTheme.palette.background.color)
        .previewDisplayName(previewTheme.displayName)
        .previewLayout(.sizeThatFits)
      }
    }
  }
}
