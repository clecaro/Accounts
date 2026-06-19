import SwiftUI

struct ManageSharedPeopleSheet: View {
    @Environment(\.dismiss) private var dismiss
    @State private var selectedPerson: SharedPerson?

    private let people = [
        SharedPerson(initials: "DV", name: "Daniel Vélez")
    ]

    var body: some View {
        NavigationStack {
            ZStack {
                Color(red: 0.96, green: 0.97, blue: 0.98)
                    .ignoresSafeArea()

                VStack(spacing: 0) {
                    List {
                        Section {
                            ForEach(people) { person in
                                Button {
                                    selectedPerson = person
                                } label: {
                                    HStack(spacing: 16) {
                                        avatar(initials: person.initials)

                                        Text(person.name)
                                            .font(.system(size: 18, weight: .semibold))
                                            .foregroundStyle(Color(red: 0.10, green: 0.13, blue: 0.22))

                                        Spacer()

                                        Image(systemName: "chevron.right")
                                            .font(.system(size: 14, weight: .semibold))
                                            .foregroundStyle(.secondary)
                                    }
                                    .padding(.vertical, 8)
                                }
                            }
                        } header: {
                            Text("Compartes el manejo de tu cuenta con:")
                                .font(.system(size: 18, weight: .bold))
                                .foregroundStyle(Color(red: 0.10, green: 0.13, blue: 0.22))
                                .textCase(nil)
                                .padding(.bottom, 8)
                        }
                    }
                    .scrollContentBackground(.hidden)

                    Button {
                        dismiss()
                    } label: {
                        Label("Agregar persona", systemImage: "plus")
                            .font(.system(size: 18, weight: .semibold))
                            .frame(maxWidth: .infinity)
                            .frame(height: 56)
                            .background(Color(red: 0.08, green: 0.04, blue: 0.28), in: Capsule())
                            .foregroundStyle(.white)
                    }
                    .padding(.horizontal, 24)
                    .padding(.bottom, 26)
                }
            }
            .navigationTitle("Cuenta compartida")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "chevron.left")
                    }
                }
            }
            .sheet(item: $selectedPerson) { person in
                SharedPersonDetailSheet(person: person)
                    .presentationDetents([.large])
                    .presentationDragIndicator(.hidden)
                    .presentationCornerRadius(28)
            }
        }
    }

    private func avatar(initials: String) -> some View {
        Circle()
            .fill(Color.gray.opacity(0.12))
            .frame(width: 54, height: 54)
            .overlay {
                Text(initials)
                    .font(.system(size: 18, weight: .medium))
                    .foregroundStyle(Color(red: 0.14, green: 0.18, blue: 0.28))
            }
    }
}

struct SharedPerson: Identifiable {
    let id = UUID()
    let initials: String
    let name: String
}
