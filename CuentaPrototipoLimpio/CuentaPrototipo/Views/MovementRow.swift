import SwiftUI

struct MovementRow: View {
    let movement: Movement

    var body: some View {
        HStack(spacing: 14) {

            Circle()
                .fill(Color.gray.opacity(0.12))
                .frame(width: 42, height: 42)
                .overlay {
                    Image(systemName: movement.icon)
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundStyle(Color.black.opacity(0.58))
                }

            VStack(alignment: .leading, spacing: 4) {

                Text(movement.title)
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundStyle(.black)

                if let subtitle = movement.subtitle {
                    Text(subtitle)
                        .font(.system(size: 12, weight: .medium))
                        .foregroundStyle(Color(red: 0.12, green: 0.38, blue: 0.75))
                        .padding(.horizontal, 8)
                        .padding(.vertical, 3)
                        .background(
                            Capsule()
                                .fill(
                                    Color(red: 0.12, green: 0.38, blue: 0.75)
                                        .opacity(0.10)
                                )
                        )
                }
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 4) {

                Text(movement.amount)
                    .font(.system(size: 17, weight: .bold))
                    .foregroundStyle(
                        movement.isIncome
                        ? Color(red: 0.12, green: 0.60, blue: 0.30)
                        : .black
                    )

                Text(movement.balance)
                    .font(.system(size: 13))
                    .foregroundStyle(Color.gray)
            }
        }
        .padding(.vertical, 12)
    }
}
