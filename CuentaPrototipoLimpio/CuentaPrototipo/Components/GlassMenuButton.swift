import SwiftUI

struct GlassMenuButton: View {
    @State private var isPressed = false
    @State private var dragOffset: CGSize = .zero

    var body: some View {
        Button {

        } label: {
            HStack(spacing: 18) {
                Image(systemName: "creditcard")
                    .font(.system(size: 22, weight: .medium))

                Image(systemName: "ellipsis")
                    .font(.system(size: 22, weight: .bold))
                    .offset(y: -1)
            }
            .foregroundStyle(Color.black.opacity(0.82))
            .frame(width: 102, height: 40)
            .background(
                Capsule()
                    .fill(Color.white.opacity(0.54))
            )
            .overlay {
                Capsule()
                    .fill(
                        Color(red: 1.0, green: 0.88, blue: 0.94)
                            .opacity(0.12)
                    )
            }
            .overlay {
                Capsule()
                    .stroke(Color.white.opacity(0.58), lineWidth: 0.7)
            }
            .scaleEffect(x: isPressed ? 1.0 + min(abs(dragOffset.width) / 220, 0.12) : 1)
            .scaleEffect(y: isPressed ? 0.94 + min(abs(dragOffset.height) / 300, 0.05) : 1)
            .offset(
                x: isPressed ? dragOffset.width * 0.08 : 0,
                y: isPressed ? dragOffset.height * 0.08 : 0
            )
            .animation(.bouncy(duration: 0.28), value: isPressed)
            .animation(.interactiveSpring(response: 0.22, dampingFraction: 0.72), value: dragOffset)
        }
        .buttonStyle(.plain)
        .simultaneousGesture(
            DragGesture(minimumDistance: 0)
                .onChanged { value in
                    isPressed = true
                    dragOffset = value.translation
                }
                .onEnded { _ in
                    isPressed = false
                    dragOffset = .zero
                }
        )
    }
}
