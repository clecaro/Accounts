import SwiftUI

struct GlassMenuButton: View {
    var body: some View {
        HStack(spacing: 18) {
            Image(systemName: "creditcard")
                .font(.system(size: 21, weight: .medium))

            Image(systemName: "ellipsis")
                .font(.system(size: 21, weight: .bold))
                .offset(y: -1)
        }
        .foregroundStyle(Color.black.opacity(0.84))
        .frame(width: 112, height: 44)
        .toolbarGlassCapsule()
        .contentShape(Capsule())
    }
}

private extension View {
    @ViewBuilder
    func toolbarGlassCapsule() -> some View {
        if #available(iOS 26.0, *) {
            self.glassEffect(.clear.interactive(), in: Capsule())
        } else {
            self
                .background(.ultraThinMaterial, in: Capsule())
                .overlay {
                    Capsule()
                        .stroke(Color.white.opacity(0.55), lineWidth: 0.7)
                }
        }
    }
}
