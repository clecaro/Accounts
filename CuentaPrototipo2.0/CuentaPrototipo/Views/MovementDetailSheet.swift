import SwiftUI

struct MovementDetailSheet: View {
    let movement: Movement
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(spacing: 20) {
            header

            VStack(spacing: 10) {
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
                                .font(.system(size: 22, weight: .semibold))
                                .foregroundStyle(Color.black.opacity(0.58))
                        }
                    }

                Text(movement.title)
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundStyle(Color(red: 0.22, green: 0.28, blue: 0.40))

                Text(movement.amount)
                    .font(.system(size: 36, weight: .bold))
                    .foregroundStyle(
                        movement.isIncome
                        ? Color(red: 0.12, green: 0.60, blue: 0.30)
                        : Color(red: 0.12, green: 0.16, blue: 0.25)
                    )

                Text("5 feb. 2026")
                    .font(.system(size: 15))
                    .foregroundStyle(.secondary)
            }

            VStack(spacing: 14) {
                DetailCard {
                    ForEach(detailRows, id: \.title) { row in
                        DetailRow(title: row.title, value: row.value)

                        if row.title != detailRows.last?.title {
                            Divider()
                        }
                    }
                }

                DetailCard {
                    DetailRow(title: "Monto", value: movement.amount.replacingOccurrences(of: "-", with: ""))
                    Divider()
                    DetailRow(title: "Saldo después", value: movement.balance)
                }
            }

            Button {

            } label: {
                Label("Explícame este movimiento", systemImage: "sparkles")
                    .font(.system(size: 17, weight: .semibold))
                    .frame(maxWidth: .infinity)
                    .frame(height: 52)
                    .background(Color(red: 0.08, green: 0.04, blue: 0.28), in: Capsule())
                    .foregroundStyle(.white)
            }

            Spacer()
        }
        .padding(.horizontal, 20)
        .padding(.top, 50)
        .presentationDragIndicator(.visible)
    }

    private var detailRows: [(title: String, value: String)] {
        switch movement.title {

        case "Depósito de nómina":
            return [
                ("Origen", "Banco Guayaquil\nDepósito de nómina"),
                ("Destino", "Carla Lecaro\nCuenta de ahorros •••1810"),
                ("Tipo", "Ingreso")
            ]

        case "Intereses de tu póliza":
            return [
                ("Origen", "Póliza Banco Guayaquil"),
                ("Destino", "Carla Lecaro\nCuenta de ahorros •••1810"),
                ("Tipo", "Intereses generados")
            ]

        case "Transferencia recibida":
            return [
                ("Origen", "Juan Pérez\nCuenta de ahorros"),
                ("Destino", "Carla Lecaro\nCuenta de ahorros •••1810"),
                ("Tipo", "Transferencia recibida")
            ]

        case "Transferencia enviada", "Jorge Echeverría Campaña":
            return [
                ("Origen", "Carla Lecaro\nCuenta de ahorros •••1810"),
                ("Destino", movement.title),
                ("Tipo", "Transferencia enviada")
            ]

        case "Supercines", "Tipti", "El Café de Tere", "Primax", "Spotify", "Fybeca", "Del Portal":
            return [
                ("Comercio", movement.title),
                ("Origen", "Carla Lecaro\nCuenta de ahorros •••1810"),
                ("Tipo", "Compra con tarjeta de débito")
            ]

        case "Interagua":
            return [
                ("Empresa", "Interagua"),
                ("Origen", "Carla Lecaro\nCuenta de ahorros •••1810"),
                ("Tipo", "Pago de servicio")
            ]

        case "Retiro sin tarjeta":
            return [
                ("Origen", "Carla Lecaro\nCuenta de ahorros •••1810"),
                ("Estado", movement.subtitle ?? "Retiro generado"),
                ("Tipo", "Retiro sin tarjeta")
            ]

        case "Retiro de tu meta":
            return [
                ("Origen", "Meta de ahorro"),
                ("Destino", "Carla Lecaro\nCuenta de ahorros •••1810"),
                ("Tipo", "Retiro de meta")
            ]

        case "Aporte a tu meta":
            return [
                ("Origen", "Carla Lecaro\nCuenta de ahorros •••1810"),
                ("Destino", "Meta de ahorro"),
                ("Tipo", "Aporte a meta")
            ]

        default:
            return [
                ("Origen", "Carla Lecaro\nCuenta de ahorros •••1810"),
                ("Destino", movement.title),
                ("Tipo", movement.isIncome ? "Ingreso" : "Egreso")
            ]
        }
    }

    private var header: some View {
        HStack {
            Button {
                dismiss()
            } label: {
                Image(systemName: "xmark")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(Color.black.opacity(0.55))
                    .frame(width: 46, height: 46)
                    .background(Color.gray.opacity(0.16), in: Circle())
            }

            Spacer()

            Text("Detalle del movimiento")
                .font(.system(size: 18, weight: .bold))

            Spacer()

            Button {

            } label: {
                Image(systemName: "square.and.arrow.up")
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(width: 46, height: 46)
                    .background(Color.blue, in: Circle())
            }
        }
    }
}

struct DetailCard<Content: View>: View {
    let content: Content

    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        VStack(spacing: 12) {
            content
        }
        .padding(18)
        .background(Color.white, in: RoundedRectangle(cornerRadius: 22, style: .continuous))
        .shadow(color: .black.opacity(0.04), radius: 12, x: 0, y: 6)
    }
}

struct DetailRow: View {
    let title: String
    let value: String

    var body: some View {
        HStack(alignment: .top) {
            Text(title)
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(Color(red: 0.14, green: 0.18, blue: 0.28))

            Spacer()

            Text(value)
                .font(.system(size: 15))
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.trailing)
        }
    }
}
