import SwiftUI

struct AccountGradientBackground: View {

    var scrollProgress: CGFloat = 0

    var body: some View {
        ZStack {
            Color.white
                .ignoresSafeArea()

            VStack(spacing: 0) {

                ZStack {

                    LinearGradient(
                        colors: [
                            Color(red: 210/255, green: 0/255, blue: 110/255),   // D2006E
                            Color(red: 190/255, green: 8/255, blue: 105/255),
                            Color(red: 163/255, green: 26/255, blue: 97/255),   // A31A61
                            Color(red: 238/255, green: 120/255, blue: 180/255),
                            Color.white.opacity(0.96)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )

                    RadialGradient(
                        colors: [
                            Color.white.opacity(0.95),
                            Color.white.opacity(0.55),
                            Color.white.opacity(0.12),
                            Color.clear
                        ],
                        center: UnitPoint(x: 0.50, y: 0.76),
                        startRadius: 20,
                        endRadius: 260
                    )

                    RadialGradient(
                        colors: [
                            Color(red: 0.22, green: 0.12, blue: 0.55).opacity(0.58),
                            Color.clear
                        ],
                        center: UnitPoint(x: 1.05, y: 0.06),
                        startRadius: 10,
                        endRadius: 250
                    )

                    LinearGradient(
                        colors: [
                            Color.clear,
                            Color.white.opacity(0.15),
                            Color.white.opacity(0.65),
                            Color.white
                        ],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                }
                .frame(height: 335)
                .offset(y: -scrollProgress * 320)

                Color.white
            }
            .ignoresSafeArea()
        }
    }
}
