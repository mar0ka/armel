import SwiftUI

public enum cornerRad {
    public static let component: CGFloat = 16
}

public enum VariableBlurDirection {
    case blurredBottomClearTop
    case blurredTopClearBottom
}

public struct VariableBlurView: View {
    public var maxBlurRadius: CGFloat
    public var direction: VariableBlurDirection

    public init(maxBlurRadius: CGFloat = 10, direction: VariableBlurDirection = .blurredBottomClearTop) {
        self.maxBlurRadius = maxBlurRadius
        self.direction = direction
    }

    public var body: some View {
        Rectangle()
            .fill(.ultraThinMaterial)
            .mask(
                LinearGradient(
                    colors: direction == .blurredBottomClearTop
                        ? [.clear, .black.opacity(0.6), .black]
                        : [.black, .black.opacity(0.6), .clear],
                    startPoint: .top,
                    endPoint: .bottom
                )
            )
    }
}
