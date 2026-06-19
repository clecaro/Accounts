import SwiftUI

struct FilterSheet: View {
    @Environment(\.dismiss) private var dismiss

    @Binding var selectedTypeFilter: String
    @Binding var selectedAmountFilter: String
    @Binding var hasActiveFilters: Bool

    @State private var localDateFilter = "Ninguna"
    @State private var localTypeFilter: String
    @State private var localAmountFilter: String

    private let blue = Color(red: 0.0, green: 0.48, blue: 1.0)

    init(
        selectedTypeFilter: Binding<String>,
        selectedAmountFilter: Binding<String>,
        hasActiveFilters: Binding<Bool>
    ) {
        self._selectedTypeFilter = selectedTypeFilter
        self._selectedAmountFilter = selectedAmountFilter
        self._hasActiveFilters = hasActiveFilters
        self._localTypeFilter = State(initialValue: selectedTypeFilter.wrappedValue)
        self._localAmountFilter = State(initialValue: selectedAmountFilter.wrappedValue)
    }

    var body: some View {
        VStack(spacing: 0) {
            header

            VStack(spacing: 12) {
                Menu {
                    Button("Ninguna") { localDateFilter = "Ninguna" }
                    Button("Hoy") { localDateFilter = "Hoy" }
                    Button("Últimos 7 días") { localDateFilter = "Últimos 7 días" }
                    Button("Últimos 15 días") { localDateFilter = "Últimos 15 días" }
                    Button("Personalizado") { localDateFilter = "Personalizado" }
                } label: {
                    FilterOptionRow(title: "Fecha", value: localDateFilter)
                }

                Menu {
                    Button("Todos") { localTypeFilter = "Todos" }
                    Button("Ingresos") { localTypeFilter = "Ingresos" }
                    Button("Egresos") { localTypeFilter = "Egresos" }
                    Button("Compras con tarjeta") { localTypeFilter = "Compras con tarjeta" }
                    Button("Transferencias") { localTypeFilter = "Transferencias" }
                } label: {
                    FilterOptionRow(title: "Tipo de movimiento", value: localTypeFilter)
                }

                Menu {
                    Button("Todos") { localAmountFilter = "Todos" }
                    Button("Menor a $20") { localAmountFilter = "Menor a $20" }
                    Button("$20 a $100") { localAmountFilter = "$20 a $100" }
                    Button("Mayor a $100") { localAmountFilter = "Mayor a $100" }
                } label: {
                    FilterOptionRow(title: "Monto", value: localAmountFilter)
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 22)

            Spacer()

            Button {
                localDateFilter = "Ninguna"
                localTypeFilter = "Todos"
                localAmountFilter = "Todos"
                selectedTypeFilter = "Todos"
                selectedAmountFilter = "Todos"
                hasActiveFilters = false
            } label: {
                Text("Restablecer")
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundStyle(blue)
            }
            .padding(.bottom, 28)
        }
        .background(Color(red: 0.95, green: 0.96, blue: 0.98))
    }

    private var header: some View {
        ZStack {
            Text("Filtrar movimientos")
                .font(.system(size: 17, weight: .bold))

            HStack {
                Button { dismiss() } label: {
                    Image(systemName: "xmark")
                        .font(.system(size: 20, weight: .medium))
                        .foregroundStyle(Color.gray)
                        .frame(width: 44, height: 44)
                        .background(Color.gray.opacity(0.14), in: Circle())
                }

                Spacer()

                Button {
                    selectedTypeFilter = localTypeFilter
                    selectedAmountFilter = localAmountFilter
                    hasActiveFilters = localDateFilter != "Ninguna" || localTypeFilter != "Todos" || localAmountFilter != "Todos"
                    dismiss()
                } label: {
                    Image(systemName: "checkmark")
                        .font(.system(size: 22, weight: .bold))
                        .foregroundStyle(.white)
                        .frame(width: 44, height: 44)
                        .background(blue, in: Circle())
                }
            }
            .padding(.horizontal, 18)
        }
        .frame(height: 68)
    }
}

struct FilterOptionRow: View {
    let title: String
    let value: String

    var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: 12) {
            Text(title)
                .lineLimit(nil)
                .fixedSize(horizontal: false, vertical: true)
                .layoutPriority(1)
            Spacer()
            Text(value)
                .foregroundStyle(Color(red: 0.52, green: 0.56, blue: 0.68))
                .multilineTextAlignment(.trailing)
                .lineLimit(nil)
                .fixedSize(horizontal: false, vertical: true)
                .layoutPriority(1)
            Image(systemName: "chevron.up.chevron.down")
                .font(.system(size: 11, weight: .semibold))
                .foregroundStyle(Color(red: 0.52, green: 0.56, blue: 0.68))
        }
        .font(.system(size: 16))
        .padding(.horizontal, 16)
        .frame(minHeight: 58)
        .background(Color.white, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
        .contentShape(Rectangle())
    }
}
