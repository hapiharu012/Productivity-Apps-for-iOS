//
//  TodoListView.swift
//  ToDo-List
//
//  Created by hapiharu012 on 2023/09/12.
//

import SwiftUI

struct ContentView: View {
  // MARK: - CONSTANTS

  private enum Constants {
    static let addButtonAnimationDuration: Double = 1.8
  }

  // MARK: - PROPERTIES

  @StateObject var todoModel = TodoViewModel(context: PersistenceController.shared.container.viewContext)
  @State private var animatingButton: Bool = false
  @State private var showingSettingsView: Bool = false

  @Environment(\.appTheme) private var theme
  @Environment(\.colorScheme) private var colorScheme

  // MARK: - BODY

  var body: some View {
    NavigationView {
      ZStack {
        TodoListView(todoModel: todoModel)

        if todoModel.todos.isEmpty {
          EmptyView()
        }
      }
      .overlay(
        FooterButtonsView(
          todoModel: todoModel,
          animatingButton: animatingButton
        )
      )
      // MARK: - SHEETS
      .sheet(isPresented: $todoModel.isNewTodo) {
        AddTodoView(todoModel: todoModel)
      }
      .sheet(isPresented: $showingSettingsView) {
        SettingsView()
      }
      // MARK: - ALERT
      .alert(isPresented: $todoModel.errorShowing2) {
        Alert(
          title: Text(todoModel.errorTitle),
          message: Text(todoModel.errorMessage),
          dismissButton: .default(Text("OK")) {
            todoModel.errorShowing2 = false
          }
        )
      }
      #if !os(macOS)
      .navigationBarTitle("Todo", displayMode: .inline)
      .toolbar {
        ToolbarItem(placement: .navigationBarTrailing) {
          NavigationBarView(showingSettingsView: $showingSettingsView)
        }
      }
      .toolbarBackground(theme.palette.background.color, for: .navigationBar)
      .toolbarBackground(.visible, for: .navigationBar)
      .toolbarColorScheme(theme.palette.barScheme.resolve(for: colorScheme), for: .navigationBar)
      #endif
      // MARK: - LIFECYCLE
      .onAppear {
        withAnimation(
          Animation.easeInOut(duration: Constants.addButtonAnimationDuration)
            .repeatForever(autoreverses: true)
        ) {
          animatingButton.toggle()
        }
      }
      .onDisappear {
        animatingButton = false
      }
    }
    .onOpenURL { _ in
      todoModel.isNewTodo = true
    }
    .navigationViewStyle(StackNavigationViewStyle())
  }
}

// MARK: - COMPONENTS

struct TodoListView: View {
  @ObservedObject var todoModel: TodoViewModel
  @Environment(\.appTheme) private var theme

  private enum Constants {
    static let todoItemVerticalPadding: CGFloat = 9
    static let todoRowPadding: CGFloat = 10
    static let todoRowMinHeight: CGFloat = 60
    static let todoRowCornerRadius: CGFloat = 10
  }

  var body: some View {
    VStack(spacing: 0) {
      FilterDropdownView(todoModel: todoModel)
        .background(theme.palette.background.color)

      List {
        ForEach(todoModel.filteredTodos, id: \.self) { todo in
          TodoItemView(todoModel: todoModel, todo: todo)
            .padding(.vertical, Constants.todoItemVerticalPadding)
        }
        .onDelete(perform: todoModel.deleteTodo)
        .onMove(perform: todoModel.moveTodo)
        .padding(.all, Constants.todoRowPadding)
        .frame(maxWidth: .infinity, minHeight: Constants.todoRowMinHeight)
        .background(theme.palette.surface.color)
        .listRowBackground(theme.palette.background.color)
        .listRowSeparator(.hidden)
        .cornerRadius(Constants.todoRowCornerRadius)
      }
      .listStyle(.plain)
      .scrollContentBackground(.hidden)
    }
    .background(theme.palette.background.color)
  }
}

struct FooterButtonsView: View {
  @ObservedObject var todoModel: TodoViewModel
  let animatingButton: Bool

  var body: some View {
    VStack {
      Spacer()
      HStack {
        if todoModel.todos.contains(where: { $0.state }) {
          DeleteCompletedButtonView(todoModel: todoModel)
        } else {
          Spacer()
        }

        Spacer()

        AddButtonView(
          todoModel: todoModel,
          animatingButton: animatingButton
        )
      }
    }
    .padding(.horizontal, 15)
  }
}

struct DeleteCompletedButtonView: View {
  @ObservedObject var todoModel: TodoViewModel
  @Environment(\.appTheme) private var theme

  private enum Constants {
    static let deleteButtonSize: CGFloat = 60
    static let deleteButtonHeight: CGFloat = 88
    static let deleteButtonShadowRadius: CGFloat = 8
    static let trashIconSize: CGFloat = 26
    static let deleteButtonLeadingPadding: CGFloat = 17
  }

  var body: some View {
    Button(action: {
      todoModel.deleteAllCompletedTodo()
    }) {
      ZStack {
        Circle()
          .fill(theme.palette.surface.color)
          .overlay(
            Circle()
              .stroke(theme.palette.border.color.opacity(0.45), lineWidth: 1)
          )
          .shadow(color: .black.opacity(0.18), radius: Constants.deleteButtonShadowRadius, y: 2)
          .frame(width: Constants.deleteButtonSize, height: Constants.deleteButtonHeight)

        Image(systemName: "trash")
          .resizable()
          .scaledToFit()
          .foregroundStyle(theme.palette.destructive.color)
          .frame(width: Constants.trashIconSize)
      }
    }
    .padding(.leading, Constants.deleteButtonLeadingPadding)
  }
}

struct AddButtonView: View {
  @ObservedObject var todoModel: TodoViewModel
  let animatingButton: Bool
  @Environment(\.appTheme) private var theme

  private enum Constants {
    static let addButtonIconSize: CGFloat = 50
    static let addButtonBackgroundCircleSize: CGFloat = 68
    static let addButtonBackgroundCircleSizeLarge: CGFloat = 88
    static let addButtonBackgroundCircleOpacity: Double = 0.28
    static let addButtonBackgroundCircleOpacityLarge: Double = 0.16
    static let addButtonScaleEffect: CGFloat = 1
    static let addButtonShadowRadius: CGFloat = 6
    static let addButtonInnerSize: CGFloat = 30
  }

  var body: some View {
    ZStack {
      Group {
        Circle()
          .fill(
            LinearGradient(
              colors: [theme.palette.accent.color, theme.palette.background.color],
              startPoint: animatingButton ? .topLeading : .bottomLeading,
              endPoint: animatingButton ? .bottomTrailing : .topTrailing
            )
          )
          .opacity(animatingButton ? Constants.addButtonBackgroundCircleOpacity : 0)
          .scaleEffect(animatingButton ? Constants.addButtonScaleEffect : 0)
          .frame(
            width: Constants.addButtonBackgroundCircleSize,
            height: Constants.addButtonBackgroundCircleSize
          )

        Circle()
          .fill(
            LinearGradient(
              colors: [theme.palette.accent.color, theme.palette.background.color],
              startPoint: animatingButton ? .topLeading : .bottomLeading,
              endPoint: animatingButton ? .bottomTrailing : .topTrailing
            )
          )
          .opacity(animatingButton ? Constants.addButtonBackgroundCircleOpacityLarge : 0)
          .scaleEffect(animatingButton ? Constants.addButtonScaleEffect : 0)
          .frame(
            width: Constants.addButtonBackgroundCircleSizeLarge,
            height: Constants.addButtonBackgroundCircleSizeLarge
          )
      }

      Button(action: {
        todoModel.isNewTodo = true
      }) {
        Image(systemName: "plus.circle.fill")
          .resizable()
          .scaledToFit()
          .foregroundStyle(theme.palette.accent.color)
          .background(
            Circle()
              .fill(theme.palette.onAccent.color)
              .frame(width: Constants.addButtonInnerSize, height: Constants.addButtonInnerSize)
          )
          .frame(width: Constants.addButtonIconSize)
          .shadow(color: .black.opacity(0.22), radius: animatingButton ? Constants.addButtonShadowRadius : 2)
      }
    }
  }
}

struct NavigationBarView: View {
  @Binding var showingSettingsView: Bool
  @Environment(\.appTheme) private var theme

  var body: some View {
    Button(action: {
      showingSettingsView.toggle()
    }) {
      Image(systemName: "paintbrush")
        .imageScale(.large)
        .foregroundStyle(theme.palette.onBackground.color)
    }
  }
}

// MARK: - PREVIEW

struct ContentView_Previews: PreviewProvider {
  static var previews: some View {
    ContentView()
      .environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
      .environment(\.appTheme, ThemeCatalog.midnightBlue)
  }
}
