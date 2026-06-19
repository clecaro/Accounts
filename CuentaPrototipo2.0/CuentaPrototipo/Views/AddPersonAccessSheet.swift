import SwiftUI

struct AddPersonAccessSheet: View {
    @Environment(\.dismiss) private var dismiss
    @State private var isShowingInviteFlow = false
    @State private var page = 0

    let onFinish: () -> Void

    var body: some View {
        Group {
            if isShowingInviteFlow {
                inviteFlow
                    .transition(.move(edge: .trailing).combined(with: .opacity))
            } else {
                introScreen
                    .transition(.move(edge: .leading).combined(with: .opacity))
            }
        }
        .animation(.smooth(duration: 0.28), value: isShowingInviteFlow)
        .background(Color.white)
    }

    private var introScreen: some View {
        VStack(spacing: 0) {
            introHeader

            GeometryReader { proxy in
                introCard
                    .padding(.horizontal, 24)
                    .frame(maxWidth: .infinity)
                    .frame(height: proxy.size.height, alignment: .center)
            }
        }
    }

    private var introHeader: some View {
        ZStack {
            Text("Invitar")
                .font(.system(size: 22, weight: .semibold))
                .foregroundStyle(.black)

            HStack {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 23, weight: .semibold))
                        .foregroundStyle(.black)
                        .frame(width: 56, height: 56)
                        .background(Color(red: 0.95, green: 0.95, blue: 0.96), in: Circle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel("Volver")

                Spacer()
            }
        }
        .frame(height: 68)
        .padding(.horizontal, 24)
        .padding(.top, 28)
    }

    private var introCard: some View {
        VStack(spacing: 0) {
            Image("HappyPigs")
                .resizable()
                .scaledToFit()
                .frame(maxWidth: 286)
                .frame(height: 198)
                .padding(.top, 42)
                .padding(.bottom, 18)

            Text("Comparte tu cuenta")
                .font(.system(size: 28, weight: .bold))
                .foregroundStyle(.black)
                .multilineTextAlignment(.center)
                .lineLimit(nil)
                .minimumScaleFactor(0.86)
                .fixedSize(horizontal: false, vertical: true)
                .padding(.horizontal, 24)

            Text("Invita a alguien de confianza para ayudarte a administrarla.")
                .font(.system(size: 19, weight: .regular))
                .foregroundStyle(Color(red: 0.58, green: 0.58, blue: 0.61))
                .multilineTextAlignment(.center)
                .lineSpacing(3)
                .fixedSize(horizontal: false, vertical: true)
                .padding(.top, 14)
                .padding(.horizontal, 30)

            Button {
                withAnimation(.smooth(duration: 0.28)) {
                    isShowingInviteFlow = true
                }
            } label: {
                Text("Invitar a alguien")
                    .font(.system(size: 19, weight: .semibold))
                    .foregroundStyle(.white)
                    .lineLimit(nil)
                    .minimumScaleFactor(0.85)
                    .frame(maxWidth: .infinity)
                    .frame(height: 58)
                    .background(Color.black, in: Capsule())
            }
            .buttonStyle(.plain)
            .padding(.horizontal, 34)
            .padding(.top, 42)
            .padding(.bottom, 32)
        }
        .frame(maxWidth: .infinity)
        .background(Color(red: 0.94, green: 0.94, blue: 0.95), in: RoundedRectangle(cornerRadius: 32, style: .continuous))
    }

    private var inviteFlow: some View {
        VStack(spacing: 0) {
            hero

            TabView(selection: $page) {
                sheetPageOne.tag(0)
                sheetPageTwo.tag(1)
            }
            .tabViewStyle(.page(indexDisplayMode: .never))

            pageIndicator

            Text("*La persona que invites actuará como firma autorizada y podrá realizar estas operaciones en tu cuenta, una vez que acepte la invitación.")
                .font(.system(size: 12))
                .foregroundStyle(Color.gray)
                .fixedSize(horizontal: false, vertical: true)
                .padding(.horizontal, 24)
                .padding(.top, 18)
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
                    .lineLimit(nil)
                    .minimumScaleFactor(0.85)
                    .frame(maxWidth: .infinity)
                    .frame(height: 56)
                    .background(Color(red: 0.08, green: 0.04, blue: 0.28), in: Capsule())
                    .foregroundStyle(.white)
            }
            .buttonStyle(.plain)
            .padding(.horizontal, 24)
            .padding(.bottom, 26)
        }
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
            .buttonStyle(.plain)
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
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 18) {
                Text("Invita a una persona a manejar tu cuenta")
                    .font(.system(size: 24, weight: .bold))
                    .foregroundStyle(Color(red: 0.10, green: 0.13, blue: 0.22))
                    .lineLimit(nil)
                    .fixedSize(horizontal: false, vertical: true)

                Text("Elige a alguien de tu confianza para que pueda manejar tu cuenta. Tú seguirás siendo el titular y tendrás el control.")
                    .font(.system(size: 15))
                    .foregroundStyle(Color(red: 0.22, green: 0.25, blue: 0.34))
                    .lineLimit(nil)
                    .fixedSize(horizontal: false, vertical: true)

                Text("La persona que invites podrá:")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(Color(red: 0.10, green: 0.13, blue: 0.22))
                    .lineLimit(nil)
                    .fixedSize(horizontal: false, vertical: true)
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
            }
            .padding(.horizontal, 24)
            .padding(.top, 22)
            .padding(.bottom, 12)
        }
    }

    private var sheetPageTwo: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 18) {
                Text("Antes de empezar, recuerda que:")
                    .font(.system(size: 24, weight: .bold))
                    .foregroundStyle(Color(red: 0.10, green: 0.13, blue: 0.22))
                    .lineLimit(nil)
                    .fixedSize(horizontal: false, vertical: true)

                Text("Estos puntos te ayudan a invitar a la persona correcta y mantener el control de tu cuenta.")
                    .font(.system(size: 15))
                    .foregroundStyle(Color(red: 0.22, green: 0.25, blue: 0.34))
                    .lineLimit(nil)
                    .fixedSize(horizontal: false, vertical: true)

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
            }
            .padding(.horizontal, 24)
            .padding(.top, 22)
            .padding(.bottom, 12)
        }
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
                    .lineLimit(nil)
                    .fixedSize(horizontal: false, vertical: true)
                    .layoutPriority(1)

                Divider()
            }
        }
        .padding(.vertical, 8)
    }
}
