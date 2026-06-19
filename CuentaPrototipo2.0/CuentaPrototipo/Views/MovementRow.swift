import SwiftUI

struct MovementRow: View {
    let movement: Movement
    let isExpanded: Bool
    let onToggleAssociatedCharges: () -> Void
    let onSelect: () -> Void

    private var hasAssociatedCharges: Bool {
        !movement.associatedCharges.isEmpty
    }

    var body: some View {
        VStack(spacing: 0) {
            HStack(alignment: .center, spacing: 14) {
                movementIcon

                HStack(alignment: .center, spacing: 8) {
                    if hasAssociatedCharges {
                        Button(action: onToggleAssociatedCharges) {
                            Image(systemName: "chevron.down")
                                .font(.system(size: 13, weight: .bold))
                                .foregroundStyle(Color.gray)
                                .frame(width: 16, height: 24)
                                .animation(.smooth(duration: 0.2), value: isExpanded)
                        }
                        .buttonStyle(.plain)
                    }

                    Button(action: onSelect) {
                        HStack(alignment: .center, spacing: 10) {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(movement.title)
                                    .font(.system(size: 17, weight: .semibold))
                                    .foregroundStyle(.black)
                                    .lineLimit(nil)
                                    .fixedSize(horizontal: false, vertical: true)

                                if let subtitle = movement.subtitle {
                                    Text(subtitle)
                                        .font(.system(size: 12, weight: .medium))
                                        .foregroundStyle(Color(red: 0.12, green: 0.38, blue: 0.75))
                                        .padding(.horizontal, 8)
                                        .padding(.vertical, 3)
                                        .background(
                                            Capsule()
                                                .fill(Color(red: 0.12, green: 0.38, blue: 0.75).opacity(0.10))
                                        )
                                }
                            }
                            .layoutPriority(1)

                            Spacer(minLength: 8)

                            VStack(alignment: .trailing, spacing: 4) {
                                Text(movement.amount)
                                    .font(.system(size: 17, weight: .bold))
                                    .foregroundStyle(movement.isIncome ? Color(red: 0.12, green: 0.60, blue: 0.30) : .black)
                                    .lineLimit(1)
                                    .minimumScaleFactor(0.85)

                                Text(movement.balance)
                                    .font(.system(size: 13))
                                    .foregroundStyle(Color.gray)
                                    .lineLimit(1)
                                    .minimumScaleFactor(0.85)
                            }
                        }
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.vertical, 12)

            if hasAssociatedCharges && isExpanded {
                associatedChargesView
                    .transition(.opacity.combined(with: .move(edge: .top)))
            }
        }
    }

    private var movementIcon: some View {
        Circle()
            .fill(Color.gray.opacity(0.12))
            .frame(width: 42, height: 42)
            .overlay {
                if movement.icon.count <= 3 && !movement.icon.contains(".") {
                    Text(movement.icon)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundStyle(Color.black.opacity(0.46))
                } else {
                    Image(systemName: movement.icon)
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundStyle(Color.black.opacity(0.58))
                }
            }
    }

    private var associatedChargesView: some View {
        HStack(alignment: .top, spacing: 14) {
            chargeTimeline
                .frame(width: 42)

            VStack(spacing: 0) {
                ForEach(movement.associatedCharges) { charge in
                    HStack(alignment: .firstTextBaseline) {
                        Text(charge.title)
                            .font(.system(size: 14))
                            .foregroundStyle(Color.gray)
                            .lineLimit(nil)
                            .fixedSize(horizontal: false, vertical: true)

                        Spacer(minLength: 12)

                        Text(charge.amount)
                            .font(.system(size: 14))
                            .foregroundStyle(Color.gray)
                            .lineLimit(1)
                            .minimumScaleFactor(0.85)
                    }
                    .padding(.vertical, 6)
                }

                Divider()
                    .padding(.top, 8)
            }
        }
        .padding(.bottom, 12)
    }

    private var chargeTimeline: some View {
        GeometryReader { proxy in
            let midX = proxy.size.width / 2

            ZStack(alignment: .top) {
                Rectangle()
                    .fill(Color(red: 0.86, green: 0.00, blue: 0.45))
                    .frame(width: 1.4, height: max(proxy.size.height - 16, 18))
                    .position(x: midX, y: proxy.size.height / 2 - 2)

                ForEach(Array(movement.associatedCharges.indices), id: \.self) { index in
                    Circle()
                        .fill(Color(red: 0.86, green: 0.00, blue: 0.45))
                        .frame(width: 8, height: 8)
                        .position(
                            x: midX,
                            y: movement.associatedCharges.count == 1
                                ? proxy.size.height / 2
                                : 10 + CGFloat(index) * max((proxy.size.height - 20) / CGFloat(movement.associatedCharges.count - 1), 0)
                        )
                }
            }
        }
        .frame(minHeight: CGFloat(max(movement.associatedCharges.count, 1)) * 34)
    }
}
