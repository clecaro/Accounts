import SwiftUI

struct CircleButton: View {
    let icon: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: icon)
                .font(.system(size: 20, weight: .semibold))
                .foregroundStyle(Color.black.opacity(0.84))
                .frame(width: 44, height: 44)
                .toolbarGlassBackground(shape: Circle())
        }
        .buttonStyle(.plain)
        .contentShape(Circle())
        .accessibilityLabel(Text(icon))
    }
}

private extension View {
    @ViewBuilder
    func toolbarGlassBackground<S: InsettableShape>(shape: S) -> some View {
        if #available(iOS 26.0, *) {
            self.glassEffect(.clear.interactive(), in: shape)
        } else {
            self
                .background(.ultraThinMaterial, in: shape)
                .overlay {
                    shape.stroke(Color.white.opacity(0.55), lineWidth: 0.7)
                }
        }
    }
}
