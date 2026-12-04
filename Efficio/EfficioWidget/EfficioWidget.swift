//
//  EfficioWidget.swift
//  EfficioWidget
//
//  Created by hapiharu012 on 2023/10/01.
//

import WidgetKit
import SwiftUI

// MARK: - PROVIDER

struct Provider: TimelineProvider {
  func placeholder(in context: Context) -> SimpleEntry {
    SimpleEntry(date: Date(), theme: ThemeCatalog.midnightBlue)
  }

  func getSnapshot(in context: Context, completion: @escaping (SimpleEntry) -> Void) {
    let entry = SimpleEntry(date: Date(), theme: ThemeStorage.currentTheme())
    completion(entry)
  }

  func getTimeline(in context: Context, completion: @escaping (Timeline<SimpleEntry>) -> Void) {
    var entries: [SimpleEntry] = []
    let currentTheme = ThemeStorage.currentTheme()
    let currentDate = Date()

    for hourOffset in 0 ..< 5 {
      if let entryDate = Calendar.current.date(byAdding: .hour, value: hourOffset, to: currentDate) {
        let entry = SimpleEntry(date: entryDate, theme: currentTheme)
        entries.append(entry)
      }
    }

    let timeline = Timeline(entries: entries, policy: .atEnd)
    completion(timeline)
  }
}

// MARK: - SIMPLE ENTRY

struct SimpleEntry: TimelineEntry {
  let date: Date
  let theme: AppTheme
}

// MARK: - EFFICIO WIDGET ENTRY VIEW

struct EfficioWidgetEntryView: View {
  var entry: SimpleEntry = SimpleEntry(date: Date(), theme: ThemeCatalog.midnightBlue)

  @Environment(\.widgetFamily) var family
  @FetchRequest(
    entity: Todo.entity(),
    sortDescriptors: [
      NSSortDescriptor(keyPath: \Todo.order, ascending: true)
    ]
  ) var todos: FetchedResults<Todo>

  private var filteredAndSortedTodos: [Todo] {
    Utility.filterAndSortTodos(Array(todos))
  }

  var body: some View {
    Group {
      switch family {
      case .systemSmall:
        EfficioWidgetSmallView(todos: filteredAndSortedTodos)
      case .systemMedium:
        EfficioWidgetMediumView(todos: filteredAndSortedTodos)
      case .accessoryCircular:
        EfficioWidgetCircular()
      case .accessoryRectangular:
        EfficioWidgetRectangular(todos: filteredAndSortedTodos)
      default:
        EfficioWidgetSmallView(todos: filteredAndSortedTodos)
      }
    }
    .environment(\.appTheme, entry.theme)
  }
}

// MARK: - EFFICIO WIDGET

struct EfficioWidget: Widget {
  let persistenceController = PersistenceController.shared
  let kind: String = ThemeStorage.widgetKind

  var body: some WidgetConfiguration {
    StaticConfiguration(kind: kind, provider: Provider()) { entry in
      EfficioWidgetEntryView(entry: entry)
        .environment(\.managedObjectContext, persistenceController.container.viewContext)
    }
    .supportedFamilies(supportedFamilies)
    .configurationDisplayName("Efficio")
    .description("This is a widget where you can see your task list.")
  }

  private var supportedFamilies: [WidgetFamily] {
    [
      .systemSmall,
      .systemMedium,
      .accessoryCircular,
      .accessoryRectangular
    ]
  }
}

// MARK: - EFFICIO WIDGET PREVIEWS

struct EfficioWidget_Previews: PreviewProvider {
  static var previews: some View {
    EfficioWidgetEntryView()
      .previewContext(WidgetPreviewContext(family: .systemSmall))
    EfficioWidgetEntryView()
      .previewContext(WidgetPreviewContext(family: .systemMedium))
    EfficioWidgetEntryView()
      .previewContext(WidgetPreviewContext(family: .accessoryRectangular))
  }
}
