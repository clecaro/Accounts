import SwiftUI

struct SharedPersonDetailSheet: View {
    let person: SharedPerson
    
    @Environment(\.dismiss) private var dismiss

    @State private var transfersEnabled = true
    @State private var debitCardEnabled = true
    @State private var movementsEnabled = true
    @State private var showDeleteConfirmation = false
    @State private var showAvatarEditor = false

    @State private var avatarColor = Color(red: 1.0, green: 0.72, blue: 0.88)

    var body: some View {
        NavigationStack {
            List {
                Section {
                    VStack(spacing: 12) {
                        Button {
                            showAvatarEditor = true
                        } label: {
                            Circle()
                                .fill(avatarColor)
                                .frame(width: 96, height: 96)
                                .overlay {
                                    Text(person.initials)
                                        .font(.system(size: 34, weight: .semibold))
                                        .foregroundStyle(.white)
                                }
                                .overlay(alignment: .bottomTrailing) {
                                    Image(systemName: "pencil")
                                        .font(.system(size: 13, weight: .bold))
                                        .foregroundStyle(.white)
                                        .frame(width: 30, height: 30)
                                        .background(Color.blue, in: Circle())
                                }
                        }
                        .buttonStyle(.plain)

                        Text(person.name)
                            .font(.system(size: 26, weight: .bold))

                        Text("Firma autorizada")
                            .font(.system(size: 15))
                            .foregroundStyle(.secondary)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 24)
                }

                Section("Permisos") {
                    Toggle("Transferencias", isOn: $transfersEnabled)
                    Toggle("Tarjeta de débito", isOn: $debitCardEnabled)
                    Toggle("Consultar movimientos", isOn: $movementsEnabled)
                }
            }
            .navigationTitle(person.name)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "chevron.left")
                    }
                }

                ToolbarItem(placement: .topBarTrailing) {
                    Menu {
                        Button(role: .destructive) {
                            showDeleteConfirmation = true
                        } label: {
                            Label("Eliminar acceso", systemImage: "trash")
                        }
                    } label: {
                        Image(systemName: "ellipsis")
                    }
                }
            }
            .sheet(isPresented: $showAvatarEditor) {
                AvatarEditorSheet(
                    selectedColor: $avatarColor,
                    initials: person.initials
                )
                .presentationDetents([.medium])
                .presentationDragIndicator(.visible)
                .presentationCornerRadius(28)
            }
            .confirmationDialog("¿Eliminar acceso?", isPresented: $showDeleteConfirmation) {
                Button("Eliminar acceso", role: .destructive) {
                    dismiss()
                }

                Button("Cancelar", role: .cancel) {}
            }
        }
    }
}

struct AvatarEditorSheet: View {
    @Environment(\.dismiss) private var dismiss
    @Binding var selectedColor: Color

    let initials: String

    private let colors: [Color] = [
        Color(red: 1.0, green: 0.72, blue: 0.88),
        Color(red: 0.68, green: 0.78, blue: 1.0),
        Color(red: 0.65, green: 0.90, blue: 0.72),
        Color(red: 0.76, green: 0.68, blue: 1.0),
        Color(red: 1.0, green: 0.78, blue: 0.48)
    ]

    var body: some View {
        NavigationStack {
            VStack(spacing: 28) {
                Circle()
                    .fill(selectedColor)
                    .frame(width: 110, height: 110)
                    .overlay {
                        Text(initials)
                            .font(.system(size: 38, weight: .semibold))
                            .foregroundStyle(.white)
                    }

                Text("Elige un color")
                    .font(.system(size: 20, weight: .bold))

                HStack(spacing: 16) {
                    ForEach(colors.indices, id: \.self) { index in
                        Button {
                            selectedColor = colors[index]
                        } label: {
                            Circle()
                                .fill(colors[index])
                                .frame(width: 48, height: 48)
                                .overlay {
                                    if colors[index] == selectedColor {
                                        Image(systemName: "checkmark")
                                            .font(.system(size: 18, weight: .bold))
                                            .foregroundStyle(.white)
                                    }
                                }
                        }
                        .buttonStyle(.plain)
                    }
                }

                Spacer()

                Button {
                    dismiss()
                } label: {
                    Text("Listo")
                        .font(.system(size: 18, weight: .semibold))
                        .frame(maxWidth: .infinity)
                        .frame(height: 56)
                        .background(Color(red: 0.08, green: 0.04, blue: 0.28), in: Capsule())
                        .foregroundStyle(.white)
                }
                .padding(.horizontal, 24)
            }
            .padding(.top, 32)
            .padding(.bottom, 24)
            .navigationTitle("Editar avatar")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}
