//
//  SettingView.swift
//  Efficio
//
//  Created by hapiharu012 on 2023/10/15.
//

import SwiftUI

struct SettingsView: View {
  // MARK: - PROPERTIES

  @Environment(\.presentationMode) var presentationMode
  @Environment(\.appTheme) private var theme
  @AppStorage(ThemeStorage.themeKey, store: ThemeStorage.sharedDefaults)
  private var selectedThemeRawValue: Int = ThemeID.midnightBlue.rawValue

  @State private var isThemeChanged: Bool = false

  private var appVersion: String {
    Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "不明"
  }

  private var selectedTheme: AppTheme {
    let id = ThemeID(rawValue: selectedThemeRawValue) ?? .midnightBlue
    return ThemeCatalog.theme(for: id)
  }

  // MARK: - BODY
  var body: some View {
    NavigationView {
      VStack(alignment: .center, spacing: 0) {
        Form {
          // MARK: - THEME SECTION
          Section(
            header: HStack(spacing: 8) {
              Text("テーマを変更:")
                .foregroundStyle(.primary)
              ThemeSwatchView(theme: selectedTheme, size: 14)
            }
          ) {
            ForEach(ThemeCatalog.allThemes) { item in
              Button(action: {
                selectedThemeRawValue = item.id.rawValue
                isThemeChanged = true
              }) {
                HStack(spacing: 12) {
                  ThemeSwatchView(theme: item, size: 22)

                  Text(item.displayName)
                    .foregroundStyle(.primary)

                  Spacer()

                  if item.id == selectedTheme.id {
                    Image(systemName: "checkmark")
                      .font(.system(size: 14, weight: .semibold))
                      .foregroundStyle(.secondary)
                  }
                }
              }
              .tint(.primary)
            }
          }
          .padding(.vertical, 3)

          // MARK: - ABOUT APP SECTION
          Section(header: Text("アプリケーションについて")) {
            SettingFormRowView(icon: "gear", firstText: "アプリケーション", secondText: "Efficio")
            SettingFormRowLinkView(
              icon: "person.bubble",
              color: .pink,
              text: "問い合わせ",
              link: "https://docs.google.com/forms/d/e/1FAIpQLScSn_b26BJZBd7NgM2XPN-_oiEIzeDF9sqbOG_DW81hHDj5pw/viewform"
            )
            SettingFormRowLinkView(icon: "star", color: .blue, text: "AppStoreでレビューを書く", link: "review")
            SettingFormRowLinkView(
              icon: "externaldrive.badge.icloud",
              color: .gray,
              text: "プライバシーポリシー",
              link: "https://www.notion.so/hapiharu012/Efficio-36096a247127491bb3f3c0f4da64da75?pvs=4"
            )
          }
          .padding(.vertical, 3)

          Section {
            SettingFormRowView(icon: "checkmark.seal", firstText: "互換性", secondText: "iPhone, iPad")
            SettingFormRowView(icon: "keyboard", firstText: "開発者", secondText: "Haruto Morishige")
            SettingFormRowView(icon: "flag", firstText: "バージョン", secondText: appVersion)
          }
          .padding(.vertical, 3)
        }
        .listStyle(GroupedListStyle())
        .environment(\.horizontalSizeClass, .regular)

        // MARK: - FOOTER
        Text("Copyright © All rights reserved.")
          .multilineTextAlignment(.center)
          .font(.footnote)
          .padding(.top, 6)
          .padding(.bottom, 8)
          .foregroundStyle(.secondary)
      }
      .toolbar {
        ToolbarItem(placement: .navigationBarTrailing) {
          Button(action: {
            presentationMode.wrappedValue.dismiss()
          }) {
            Image(systemName: "xmark")
              .foregroundStyle(.primary)
          }
        }
      }
      .navigationBarTitle("Settings", displayMode: .inline)
    }
    .navigationViewStyle(StackNavigationViewStyle())
    .alert(isPresented: $isThemeChanged) {
      Alert(
        title: Text("テーマを変更しました。"),
        message: Text("変更後 :  \(selectedTheme.displayName)"),
        dismissButton: .default(Text("OK")) {
          isThemeChanged = false
        }
      )
    }
  }
}

/// テーマのベース背景色とアクセント色を同時に確認できる2色スウォッチ。
/// 背景色が近いテーマ同士（モノトーンミニマル／リフレッシュ等）でも一目で識別でき、
/// ダークモードのシステムForm上でも境界線で埋もれないようにする。
private struct ThemeSwatchView: View {
  let theme: AppTheme
  let size: CGFloat

  var body: some View {
    ZStack {
      Circle()
        .fill(theme.palette.background.color)

      Circle()
        .fill(theme.palette.accent.color)
        .frame(width: size * 0.45, height: size * 0.45)

      Circle()
        .strokeBorder(Color.primary.opacity(0.22), lineWidth: 1)
    }
    .frame(width: size, height: size)
  }
}

// MARK: - PREVIEW

struct SettingsView_Previews: PreviewProvider {
  static var previews: some View {
    SettingsView()
      .environment(\.appTheme, ThemeCatalog.midnightBlue)
  }
}
