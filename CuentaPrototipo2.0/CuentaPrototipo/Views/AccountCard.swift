import SwiftUI

struct AccountCard: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 44) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 5) {
                    Text("CUENTA DE AHORROS")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundStyle(.white)

                    Text("005251810")
                        .font(.system(size: 13))
                        .foregroundStyle(.white.opacity(0.86))
                }

                Spacer()

                Text("🐷")
                    .font(.system(size: 32))
            }

            VStack(alignment: .leading, spacing: 8) {
                Text("DISPONIBLE")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(.white.opacity(0.9))

                Text("$2,731.31")
                    .font(.system(size: 38, weight: .bold))
                    .foregroundStyle(.white)
            }
        }
        .padding(24)
        .frame(maxWidth: .infinity, minHeight: 186, alignment: .leading)
        .background(
            Color(red: 0.78, green: 0.00, blue: 0.42),
            in: RoundedRectangle(cornerRadius: 22, style: .continuous)
        )
    }
}
