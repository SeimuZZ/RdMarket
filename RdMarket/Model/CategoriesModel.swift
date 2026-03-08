import SwiftUI

struct Categories: Identifiable {
    var id: UUID = .init()
    var category: String
    var image: String
    var color: Color
    var trailing: CGFloat
}

var categoriesList = [
    Categories(category: "Шоколад", image: "choco", color: .pink, trailing: -160),
    Categories(category: "Чипсы", image: "chips", color: .yellow, trailing: -210),
    Categories(category: "Напитки", image: "drinks", color: .green, trailing: -140),
    Categories(category: "Фрукты", image: "fruits", color: .orange, trailing: -160),
    Categories(category: "Орехи", image: "nuts", color: .blue, trailing: -160),
    Categories(category: "Сухарики", image: "rusks", color: .brown, trailing: -210),
    Categories(category: "Семечки", image: "seeds", color: .red, trailing: -160),
    Categories(category: "Торты", image: "cakes", color: .purple, trailing: -120),
]
