import SwiftUI

extension Color {
    static let lunarnelBg     = Color(red: 0.04, green: 0.03, blue: 0.06)
    static let lunarnelPurple = Color(red: 0.48, green: 0.22, blue: 0.96)
    static let lunarnelGreen  = Color(red: 0.12, green: 0.88, blue: 0.56)
    static let lunarnelWhite  = Color.white
}

struct LunarnelBackground: View {
    var body: some View {
        ZStack {
            Color.lunarnelBg.ignoresSafeArea()

            RadialGradient(
                colors: [Color.lunarnelPurple.opacity(0.38), .clear],
                center: .topTrailing,
                startRadius: 20,
                endRadius: 380
            )
            .ignoresSafeArea()

            RadialGradient(
                colors: [Color.lunarnelGreen.opacity(0.28), .clear],
                center: .bottomLeading,
                startRadius: 20,
                endRadius: 340
            )
            .ignoresSafeArea()
        }
    }
}
