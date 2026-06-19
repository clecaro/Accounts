import SwiftUI

struct SharedAvatarsButton: View {
    let action: () -> Void

    @State private var isPressed = false
    @State private var dragOffset: CGSize = .zero

    var body: some View {
        Button {
            action()
        } label: {
            HStack(spacing: -10) {
                avatar(text: "DV", color: Color(red: 1.0, green: 0.72, blue: 0.88))
                avatar(text: "CL", color: Color(red: 0.68, green: 0.78, blue: 1.0))
            }
            .padding(.horizontal, 10)
            .frame(height: 40)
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

    private func avatar(text: String, color: Color) -> some View {
        Circle()
            .fill(color)
            .frame(width: 30, height: 30)
            .overlay {
                Text(text)
                    .font(.system(size: 11, weight: .bold))
                    .foregroundStyle(.white)
            }
            .overlay {
                Circle()
                    .stroke(Color.white.opacity(0.9), lineWidth: 1.5)
            }
    }
}
