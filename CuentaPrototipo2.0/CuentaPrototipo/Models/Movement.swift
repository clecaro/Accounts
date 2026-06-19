import SwiftUI

struct Movement: Identifiable {
    let id = UUID()
    let dateGroup: String?
    let icon: String
    let title: String
    let subtitle: String?
    let amount: String
    let balance: String
    let isIncome: Bool
    let associatedCharges: [AssociatedCharge]

    init(
        dateGroup: String?,
        icon: String,
        title: String,
        subtitle: String?,
        amount: String,
        balance: String,
        isIncome: Bool,
        associatedCharges: [AssociatedCharge] = []
    ) {
        self.dateGroup = dateGroup
        self.icon = icon
        self.title = title
        self.subtitle = subtitle
        self.amount = amount
        self.balance = balance
        self.isIncome = isIncome
        self.associatedCharges = associatedCharges
    }
}

struct AssociatedCharge: Identifiable {
    let id = UUID()
    let title: String
    let amount: String
}

let sampleMovements: [Movement] = [

    // MARK: - Hoy

    Movement(
        dateGroup: "Hoy",
        icon: "CL",
        title: "Carla Lecaro",
        subtitle: nil,
        amount: "-$735.00",
        balance: "$490.42",
        isIncome: false,
        associatedCharges: [
            AssociatedCharge(title: "Comisión interbancaria", amount: "-$0.18"),
            AssociatedCharge(title: "IVA 15%", amount: "-$0.03")
        ]
    ),

    Movement(
        dateGroup: nil,
        icon: "leaf.fill",
        title: "Intereses de tu póliza",
        subtitle: nil,
        amount: "+$12.84",
        balance: "$2,381.31",
        isIncome: true
    ),

    Movement(
        dateGroup: nil,
        icon: "dollarsign.square.fill",
        title: "Retiro sin tarjeta",
        subtitle: "Pendiente de retiro",
        amount: "-$20.00",
        balance: "$2,368.47",
        isIncome: false
    ),

    // MARK: - Ayer

    Movement(
        dateGroup: "Ayer",
        icon: "person.crop.circle.fill",
        title: "Isabela Jácome",
        subtitle: nil,
        amount: "-$40.18",
        balance: "$2,388.47",
        isIncome: false
    ),

    Movement(
        dateGroup: nil,
        icon: "creditcard.fill",
        title: "Supercines",
        subtitle: nil,
        amount: "-$20.00",
        balance: "$2,428.65",
        isIncome: false
    ),

    Movement(
        dateGroup: nil,
        icon: "creditcard.fill",
        title: "Pago de tarjeta",
        subtitle: nil,
        amount: "-$30.00",
        balance: "$2,448.65",
        isIncome: false
    ),

    // MARK: - 15 junio

    Movement(
        dateGroup: "15 junio",
        icon: "drop.fill",
        title: "Interagua",
        subtitle: nil,
        amount: "-$30.00",
        balance: "$2,478.65",
        isIncome: false
    ),

    Movement(
        dateGroup: nil,
        icon: "building.columns.fill",
        title: "Retiro de tu meta",
        subtitle: nil,
        amount: "-$40.00",
        balance: "$2,508.65",
        isIncome: false
    ),

    Movement(
        dateGroup: nil,
        icon: "graduationcap.fill",
        title: "Aporte a tu meta",
        subtitle: nil,
        amount: "+$40.00",
        balance: "$2,548.65",
        isIncome: true
    ),

    // MARK: - 10 ago. 2025

    Movement(
        dateGroup: "10 ago. 2025",
        icon: "arrow.down.circle.fill",
        title: "Transferencia recibida",
        subtitle: nil,
        amount: "+$200.00",
        balance: "$2,508.65",
        isIncome: true
    ),

    Movement(
        dateGroup: nil,
        icon: "cart.fill",
        title: "Tipti",
        subtitle: nil,
        amount: "-$18.70",
        balance: "$2,308.65",
        isIncome: false
    ),

    Movement(
        dateGroup: nil,
        icon: "fork.knife",
        title: "El Café de Tere",
        subtitle: nil,
        amount: "-$9.45",
        balance: "$2,327.35",
        isIncome: false
    ),

    Movement(
        dateGroup: nil,
        icon: "fuelpump.fill",
        title: "Primax",
        subtitle: nil,
        amount: "-$25.00",
        balance: "$2,336.80",
        isIncome: false
    ),

    // MARK: - 8 ago. 2025

    Movement(
        dateGroup: "8 ago. 2025",
        icon: "music.note",
        title: "Spotify",
        subtitle: nil,
        amount: "-$5.99",
        balance: "$2,361.80",
        isIncome: false
    ),

    Movement(
        dateGroup: nil,
        icon: "cross.case.fill",
        title: "Fybeca",
        subtitle: nil,
        amount: "-$12.80",
        balance: "$2,367.79",
        isIncome: false
    ),

    Movement(
        dateGroup: nil,
        icon: "bag.fill",
        title: "Del Portal",
        subtitle: nil,
        amount: "-$3.65",
        balance: "$2,380.59",
        isIncome: false
    ),

    Movement(
        dateGroup: nil,
        icon: "arrow.up.right.circle.fill",
        title: "Transferencia enviada",
        subtitle: nil,
        amount: "-$50.00",
        balance: "$2,384.24",
        isIncome: false
    )
]
