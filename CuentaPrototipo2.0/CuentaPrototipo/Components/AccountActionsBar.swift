import SwiftUI

struct AccountActionsBar: View {
    var body: some View {
        HStack(spacing: 12) {
            Button {

            } label: {
                Text("Pagar")
                    .font(.system(size: 18, weight: .medium))
                    .foregroundStyle(Color.black.opacity(0.88))
                    .frame(maxWidth: .infinity)
                    .frame(height: 56)
                    .background(
                        Capsule()
                            .fill(Color.white.opacity(0.86))
                    )
                    .overlay {
                        Capsule()
                            .stroke(Color.white.opacity(0.9), lineWidth: 0.8)
                    }
                    .shadow(color: .black.opacity(0.06), radius: 14, x: 0, y: 6)
            }
            .buttonStyle(.plain)

            Menu {
                Button {
                    
                } label: {
                    Label("Retiro sin tarjeta", systemImage: "arrow.down")
                }

                Button {
                    
                } label: {
                    Label("Solicitar dinero", systemImage: "person.2")
                }

                Button {
                    
                } label: {
                    Label("Recibir remesas", systemImage: "globe")
                }

                Divider()

                Button {
                    
                } label: {
                    Label("Depositar cheque", systemImage: "doc.text")
                }

            } label: {
                Image(systemName: "ellipsis")
                    .font(.system(size: 24, weight: .bold))
                    .foregroundStyle(Color.black.opacity(0.88))
                    .frame(width: 56, height: 56)
                    .background(
                        Circle()
                            .fill(Color.white.opacity(0.86))
                    )
                    .overlay {
                        Circle()
                            .stroke(Color.white.opacity(0.9), lineWidth: 0.8)
                    }
                    .shadow(color: .black.opacity(0.06), radius: 14, x: 0, y: 6)
            }
            .buttonStyle(.plain)
        }
    }
}
