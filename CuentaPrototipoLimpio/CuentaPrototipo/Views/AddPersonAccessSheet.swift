import SwiftUI

struct AddPersonAccessSheet: View {
    @Environment(\.dismiss) private var dismiss
    @State private var page = 0

    let onFinish: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            hero

            TabView(selection: $page) {
                sheetPageOne.tag(0)
                sheetPageTwo.tag(1)
            }
            .tabViewStyle(.page(indexDisplayMode: .never))

            pageIndicator

            Spacer()

            Text("*La persona que invites actuará como firma autorizada y podrá realizar estas operaciones en tu cuenta, una vez que acepte la invitación.")
                .font(.system(size: 12))
                .foregroundStyle(Color.gray)
                .padding(.horizontal, 24)
                .padding(.bottom, 18)

            Button {
                if page == 0 {
                    withAnimation(.smooth) {
                        page = 1
                    }
                } else {
                    onFinish()
                    dismiss()
                }
            } label: {
                Text(page == 0 ? "Continuar" : "Agregar a una persona")
                    .font(.system(size: 18, weight: .semibold))
                    .frame(maxWidth: .infinity)
                    .frame(height: 56)
                    .background(Color(red: 0.08, green: 0.04, blue: 0.28), in: Capsule())
                    .foregroundStyle(.white)
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 26)
        }
        .background(Color.white)
    }

    private var hero: some View {
        ZStack(alignment: .topLeading) {
            LinearGradient(
                colors: [
                    Color(red: 0.90, green: 0.93, blue: 0.98),
                    Color(red: 0.96, green: 0.97, blue: 1.00)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            Button {
                dismiss()
            } label: {
                Image(systemName: "xmark")
                    .font(.system(size: 22, weight: .medium))
                    .foregroundStyle(.gray)
                    .frame(width: 46, height: 46)
                    .background(Color.gray.opacity(0.12), in: Circle())
            }
            .padding(.leading, 18)
            .padding(.top, 18)

            HStack(spacing: 18) {
                Text("🐷")
                    .font(.system(size: 72))

                Image(systemName: "arrowshape.turn.up.right.fill")
                    .font(.system(size: 22, weight: .bold))
                    .foregroundStyle(.white)
                    .frame(width: 46, height: 46)
                    .background(Color.blue, in: RoundedRectangle(cornerRadius: 14))
                    .offset(y: -14)

                Text("🐷")
                    .font(.system(size: 72))
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .frame(height: 180)
        .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
    }

    private var sheetPageOne: some View {
        VStack(alignment: .leading, spacing: 18) {
            Text("Invita a una persona a manejar tu cuenta")
                .font(.system(size: 24, weight: .bold))
                .foregroundStyle(Color(red: 0.10, green: 0.13, blue: 0.22))

            Text("Elige a alguien de tu confianza para que pueda manejar tu cuenta. Tú seguirás siendo el titular y tendrás el control.")
                .font(.system(size: 15))
                .foregroundStyle(Color(red: 0.22, green: 0.25, blue: 0.34))

            Text("La persona que invites podrá:")
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(Color(red: 0.10, green: 0.13, blue: 0.22))
                .padding(.top, 4)

            VStack(spacing: 0) {
                PermissionRow(
                    icon: "cylinder.split.1x2.fill",
                    text: "Realizar transacciones con el dinero disponible, incluyendo pagos y retiros en ventanilla."
                )

                PermissionRow(
                    icon: "creditcard.fill",
                    text: "Solicitar una tarjeta de débito adicional, con tu aprobación, para compras y retiros."
                )

                PermissionRow(
                    icon: "iphone",
                    text: "Consultar el saldo y movimientos de tu cuenta desde su App."
                )
            }

            Spacer()
        }
        .padding(.horizontal, 24)
        .padding(.top, 22)
    }

    private var sheetPageTwo: some View {
        VStack(alignment: .leading, spacing: 18) {
            Text("Antes de empezar, recuerda que:")
                .font(.system(size: 24, weight: .bold))
                .foregroundStyle(Color(red: 0.10, green: 0.13, blue: 0.22))

            Text("Estos puntos te ayudan a invitar a la persona correcta y mantener el control de tu cuenta.")
                .font(.system(size: 15))
                .foregroundStyle(Color(red: 0.22, green: 0.25, blue: 0.34))

            VStack(spacing: 0) {
                PermissionRow(
                    icon: "person.badge.plus",
                    text: "Puedes invitar a quien desees, como un familiar, pareja o socio."
                )

                PermissionRow(
                    icon: "person.crop.circle.badge.checkmark",
                    text: "La persona que invites debe tener una cuenta en Banco Guayaquil."
                )

                PermissionRow(
                    icon: "person.3.fill",
                    text: "Puedes invitar a máximo 4 personas."
                )
            }

            Spacer()
        }
        .padding(.horizontal, 24)
        .padding(.top, 22)
    }

    private var pageIndicator: some View {
        HStack(spacing: 8) {
            indicatorDot(isActive: page == 0)
            indicatorDot(isActive: page == 1)
        }
        .padding(.top, 4)
    }

    private func indicatorDot(isActive: Bool) -> some View {
        Capsule()
            .fill(isActive ? Color.blue : Color.gray.opacity(0.35))
            .frame(width: isActive ? 22 : 8, height: 8)
            .animation(.smooth(duration: 0.22), value: page)
    }
}

struct PermissionRow: View {
    let icon: String
    let text: String

    var body: some View {
        HStack(alignment: .top, spacing: 16) {
            Image(systemName: icon)
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(Color(red: 0.08, green: 0.10, blue: 0.17))
                .frame(width: 44, height: 44)
                .background(Color.gray.opacity(0.08), in: Circle())

            VStack(alignment: .leading, spacing: 14) {
                Text(text)
                    .font(.system(size: 15))
                    .foregroundStyle(Color(red: 0.42, green: 0.46, blue: 0.58))

                Divider()
            }
        }
        .padding(.vertical, 8)
    }
}
