//
//  EmptyView.swift
//  ToDo-List
//
//  Created by hapiharu012 on 2023/09/14.
//

import SwiftUI

struct EmptyView: View {
  @Environment(\.appTheme) private var theme

  // MARK: - BODY

  var body: some View {
    ZStack {
      VStack(alignment: .center, spacing: 10) {
        Image("back")
          .renderingMode(.template)
          .resizable()
          .scaledToFit()
          .frame(
            minWidth: 256,
            idealWidth: 280,
            maxWidth: 360,
            minHeight: 256,
            idealHeight: 280,
            maxHeight: 360,
            alignment: .center
          )
          .layoutPriority(1)
          .foregroundStyle(theme.palette.accent.color)

        VStack {
          Text("75%")
            .fontWeight(.heavy)
            .foregroundStyle(theme.palette.onAccent.color)
            .font(.system(.title, design: .rounded))
            .padding(.top)

          Text("この数字が何だかわかりますか？")
            .font(.title3)
            .foregroundStyle(theme.palette.onAccent.color)

          (
            Text("Todoリストに書いてあるタスクの中で無駄なタスクの割合です。Todoリストをつけた場合半分(50%)は手をつけられないタスク、さらに残りの半分の半分(25%)は手をつければ5分以内で終わる様なタスクだと言われています。最低限をリストアップし今日の「")
            +
            Text("マストワン")
              .bold()
              .font(.title3)
            +
            Text("」(Todoリストの優先度の高いタスク)を決めてから1日を過ごしましょう。")
          )
          .lineSpacing(3)
          .layoutPriority(0.5)
          .font(.system(.footnote, design: .rounded))
          .foregroundStyle(theme.palette.onAccent.color)
          .padding()
        }
        .background(theme.palette.accent.color)
        .overlay(
          RoundedRectangle(cornerRadius: 20)
            .stroke(theme.palette.accent.color, lineWidth: 1)
        )
        .clipShape(RoundedRectangle(cornerRadius: 20))
      }
      .padding(.horizontal)
    }
    .frame(minWidth: 0, maxWidth: .infinity, minHeight: 0, maxHeight: .infinity)
    .background(theme.palette.background.color)
    .edgesIgnoringSafeArea(.all)
  }
}

// MARK: - PREVIEW
struct EmptyView_Previews: PreviewProvider {
  static var previews: some View {
    EmptyView()
      .environment(\.appTheme, ThemeCatalog.midnightBlue)
  }
}
