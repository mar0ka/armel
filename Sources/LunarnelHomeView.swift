import SwiftUI

struct LunarnelHomeView: View {
    @State private var showPasscode = false
    @State private var statusText = "Готово к работе"

    var body: some View {
        NavigationStack {
            ZStack(alignment: .bottom) {
                LunarnelBackground()

                ScrollView {
                    VStack(spacing: 22) {
                        headerSection
                        quickActions
                        menuSection
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 20)
                    .padding(.bottom, 150)
                }

                VStack(spacing: 8) {
                    Button {
                        showPasscode = true
                    } label: {
                        ButtonLabel(text: "Открыть Passcode", icon: "arrow.right")
                    }
                    .buttonStyle(PrimaryButtonStyle(color: .lunarnelPurple))

                    Button("Сбросить статус") {
                        statusText = "Готово к работе"
                    }
                    .buttonStyle(TinyButtonStyle(color: .lunarnelWhite))
                }
                .modifier(OverlayBackground(stickBottomPadding: true))
            }
        }
        .sheet(isPresented: $showPasscode) {
            LunarnelPasscodeView()
        }
    }

    private var headerSection: some View {
        VStack(spacing: 12) {
            ZStack {
                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [.lunarnelBg, .lunarnelPurple.opacity(0.9), .lunarnelGreen.opacity(0.85)],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .frame(width: 88, height: 88)
                    .overlay(
                        RoundedRectangle(cornerRadius: 24, style: .continuous)
                            .stroke(Color.lunarnelWhite.opacity(0.25), lineWidth: 1)
                    )
                    .shadow(color: Color.lunarnelPurple.opacity(0.5), radius: 22, y: 10)

                Image(systemName: "moon.fill")
                    .font(.system(size: 40, weight: .semibold))
                    .foregroundStyle(Color.lunarnelWhite)
            }

            Text("Lunarnel")
                .font(.largeTitle.bold())
                .foregroundStyle(Color.lunarnelWhite)

            Text(statusText)
                .font(.subheadline)
                .foregroundStyle(Color.lunarnelGreen)
        }
        .padding(.vertical, 10)
    }

    private var quickActions: some View {
        HStack(spacing: 12) {
            Button {
                statusText = "Модуль активен"
            } label: {
                ButtonLabel(text: "Запуск", icon: "bolt.fill")
            }
            .buttonStyle(FancyButtonStyle(color: .lunarnelGreen))

            Button {
                showPasscode = true
            } label: {
                ButtonLabel(text: "Passcode", icon: "lock.shield.fill")
            }
            .buttonStyle(FancyButtonStyle(color: .lunarnelPurple))
        }
    }

    private var menuSection: some View {
        VStack(spacing: 10) {
            Button {
                showPasscode = true
            } label: {
                NavigationLabel(text: "Темы пасскода", icon: "square.grid.3x3.fill")
                    .foregroundStyle(Color.lunarnelWhite)
                    .padding()
                    .background(Color.lunarnelWhite.opacity(0.06), in: RoundedRectangle(cornerRadius: 16, style: .continuous))
            }
            .buttonStyle(.plain)
            .modifier(FadeAnimation())

            Button {
                statusText = "PartyUI подключён"
            } label: {
                ButtonLabel(text: "Проверить UI", icon: "sparkles")
            }
            .buttonStyle(TranslucentButtonStyle(color: .lunarnelWhite))
        }
    }
}
