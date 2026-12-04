//
//  EfficioApp.swift
//  Efficio
//
//  Created by hapiharu012 on 2023/09/24.
//

import SwiftUI

@main
struct EfficioApp: App {
  init() {
    ThemeStorage.migrateIfNeeded()
  }

  var body: some Scene {
    WindowGroup {
      SprashView()
        .applyAppThemeRoot()
    }
  }
}
