//
//  ToggleView.swift
//  Efficio
//
//  Created by hapiharu012 on 2023/10/15.
//

import SwiftUI

struct CustomToggleStyle: ToggleStyle {
  @Environment(\.appTheme) private var theme

  // MARK: - MAKE BODY
  func makeBody(configuration: Self.Configuration) -> some View {
    HStack {
      configuration.label
      Spacer().frame(width: 70)

      Rectangle()
        .fill(configuration.isOn ? theme.palette.toggleOn.color : theme.palette.toggleOff.color)
        .frame(width: 49, height: 30, alignment: .center)
        .cornerRadius(100)
        .overlay(
          Circle()
            .fill(Color.white)
            .frame(width: 26, height: 26)
            .padding(4)
            .offset(x: configuration.isOn ? 9.7 : -9.6)
            .shadow(radius: 2)
        )
        .onTapGesture {
          configuration.isOn.toggle()
          UIImpactFeedbackGenerator(style: .light).impactOccurred()
        }
    }
  }
}
