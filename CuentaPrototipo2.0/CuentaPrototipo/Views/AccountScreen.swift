import SwiftUI

struct AccountScreen: View {

    @State private var searchText = ""
    @State private var scrollOffset: CGFloat = 0
    @State private var selectedMovement: Movement?

    @State private var showAddPersonSheet = false
    @State private var showManagePeopleSheet = false
    @State private var hasAddedPerson = false
    @State private var showFilterSheet = false
    @State private var hasActiveFilters = false
    @State private var expandedMovementIDs: Set<UUID> = []
    @State private var selectedTypeFilter = "Todos"
    @State private var selectedAmountFilter = "Todos"
    @State private var localDateFilter = "Ninguna"

    private var collapseProgress: CGFloat {
        min(max(scrollOffset / 180, 0), 1)
    }
    private var filteredMovements: [Movement] {
        sampleMovements.filter { movement in
            let typeMatches: Bool

            switch selectedTypeFilter {
            case "Ingresos":
                typeMatches = movement.isIncome

            case "Egresos":
                typeMatches = !movement.isIncome

            case "Compras con tarjeta":
                typeMatches = [
                    "Supercines",
                    "Tipti",
                    "El Café de Tere",
                    "Primax",
                    "Spotify",
                    "Fybeca",
                    "Del Portal",
                    "Pago de tarjeta"
                ].contains(movement.title)

            case "Transferencias":
                typeMatches = movement.title.contains("Transferencia") ||
                              movement.title.contains("Jácome") ||
                              movement.title.contains("Echeverría")

            default:
                typeMatches = true
            }

            let amountValue = Double(
                movement.amount
                    .replacingOccurrences(of: "$", with: "")
                    .replacingOccurrences(of: "+", with: "")
                    .replacingOccurrences(of: "-", with: "")
                    .replacingOccurrences(of: ",", with: "")
            ) ?? 0

            let amountMatches: Bool

            switch selectedAmountFilter {
            case "Menor a $20":
                amountMatches = amountValue < 20

            case "$20 a $100":
                amountMatches = amountValue >= 20 && amountValue <= 100

            case "Mayor a $100":
                amountMatches = amountValue > 100

            default:
                amountMatches = true
            }

            return typeMatches && amountMatches
        }
    }
    var body: some View {
        NavigationStack {
            ZStack {
                AccountGradientBackground(scrollProgress: collapseProgress)

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 22) {
                        Color.clear
                            .frame(height: 60)

                        AccountCard()
                            .offset(y: -collapseProgress * 92)

                        movementsList
                            .offset(y: -collapseProgress * 110)
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 92)
                }
                .onScrollGeometryChange(for: CGFloat.self) { geometry in
                    geometry.contentOffset.y
                } action: { _, newValue in
                    scrollOffset = newValue
                }

                VStack {
                    topBar
                    Spacer()
                }
                .padding(.horizontal, 20)
                .zIndex(10)
            }
            .safeAreaInset(edge: .bottom) {
                bottomSearch
            }
            .sheet(item: $selectedMovement) { movement in
                MovementDetailSheet(movement: movement)
                    .presentationDetents([.fraction(0.58), .large])
                    .presentationDragIndicator(.visible)
            }
            .sheet(isPresented: $showAddPersonSheet) {
                AddPersonAccessSheet {
                    hasAddedPerson = true
                }
                .presentationDetents([.large])
                .presentationDragIndicator(.hidden)
                .presentationCornerRadius(28)
            }
            .sheet(isPresented: $showManagePeopleSheet) {
                ManageSharedPeopleSheet()
                    .presentationDetents([.large])
                    .presentationDragIndicator(.hidden)
                    .presentationCornerRadius(28)
            }
            .sheet(isPresented: $showFilterSheet) {
                FilterSheet(
                    selectedTypeFilter: $selectedTypeFilter,
                    selectedAmountFilter: $selectedAmountFilter,
                    hasActiveFilters: $hasActiveFilters
                )
                    .presentationDetents([.medium, .large])
                    .presentationDragIndicator(.visible)
                    .presentationCornerRadius(28)
            }
        }
    }

    private var topBar: some View {
        HStack(alignment: .center) {
            CircleButton(icon: "chevron.left") {
            }

            Spacer(minLength: 16)

            Menu {
                Button {
                } label: {
                    Label("Compartir datos", systemImage: "square.and.arrow.up")
                }

                Button {
                } label: {
                    Label("Documentos", systemImage: "doc.text")
                }

                Button {
                    showAddPersonSheet = true
                } label: {
                    Label("Invitar", systemImage: "person.crop.circle.badge.plus")
                }

                Button {
                } label: {
                    Label("Personalizar cuenta", systemImage: "gearshape")
                }
            } label: {
                GlassMenuButton()
            }
            .menuOrder(.fixed)
            .menuStyle(.button)
            .buttonStyle(.plain)
        }
        .frame(height: 52)
        .padding(.top, 8)
        .padding(.bottom, 10)
    }

    private var movementsList: some View {
        VStack(spacing: 0) {
            ForEach(filteredMovements) { movement in
                if let date = movement.dateGroup {
                    Text(date)
                        .font(.system(size: 15))
                        .foregroundStyle(.gray)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.top, date == "Hoy" ? 0 : 18)
                        .padding(.bottom, 10)
                }

                MovementRow(
                    movement: movement,
                    isExpanded: expandedMovementIDs.contains(movement.id),
                    onToggleAssociatedCharges: {
                        withAnimation(.smooth(duration: 0.22)) {
                            if expandedMovementIDs.contains(movement.id) {
                                expandedMovementIDs.remove(movement.id)
                            } else {
                                expandedMovementIDs.insert(movement.id)
                            }
                        }
                    },
                    onSelect: {
                        selectedMovement = movement
                    }
                )
                .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
    }

    private var bottomSearch: some View {
        HStack(spacing: 10) {
            Button {
                showFilterSheet = true
            } label: {
                Image(systemName: "line.3.horizontal.decrease")
                    .font(.system(size: 19, weight: .semibold))
                    .foregroundStyle(
                        hasActiveFilters
                        ? Color.blue
                        : Color.black.opacity(0.8)
                    )
                    .frame(width: 50, height: 50)
                    .background(
                        Capsule()
                            .fill(.ultraThinMaterial)
                    )
                    .overlay {
                        Capsule()
                            .stroke(Color.white.opacity(0.75), lineWidth: 0.8)
                    }
                    .shadow(color: .black.opacity(0.10), radius: 18, x: 0, y: 8)
            }
            .buttonStyle(.plain)

            HStack(spacing: 10) {
                Image(systemName: "magnifyingglass")
                    .font(.system(size: 20, weight: .medium))
                    .foregroundStyle(Color.black.opacity(0.8))

                TextField("Buscar movimiento", text: $searchText)
                    .font(.system(size: 16))
                    .lineLimit(1)
            }
            .padding(.leading, 18)
            .padding(.trailing, 14)
            .frame(height: 58)
            .frame(maxWidth: .infinity)
            .background(
                Capsule()
                    .fill(.ultraThinMaterial)
            )
            .overlay {
                Capsule()
                    .stroke(Color.white.opacity(0.75), lineWidth: 0.8)
            }
            .shadow(color: .black.opacity(0.10), radius: 18, x: 0, y: 8)

            Button {
            } label: {
                Image(systemName: "sparkles")
                    .font(.system(size: 23, weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(width: 58, height: 58)
                    .background(
                        LinearGradient(
                            colors: [
                                Color(red: 0.92, green: 0.06, blue: 0.55),
                                Color(red: 0.43, green: 0.25, blue: 0.95)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        in: Circle()
                    )
                    .shadow(color: Color(red: 0.60, green: 0.12, blue: 0.85).opacity(0.35), radius: 18, x: 0, y: 8)
            }
            .buttonStyle(.plain)
        }
        .padding(.horizontal, 20)
        .padding(.bottom, 8)
    }
}
