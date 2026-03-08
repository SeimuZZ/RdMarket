import SwiftUI

struct Product: Identifiable {
    var id: UUID = .init()
    var name: String
    var category: String
    var image: String
    var color: Color
    var price: Int
}

var productList = [
    Product(name: "Alpen Gold", category: "Шоколад", image: "image 1", color: .pink, price: 119),
    Product(name: "Мини-кексы", category: "Шоколад", image: "image 2", color: .yellow, price: 149),
    Product(name: "Pringles", category: "Чипсы", image: "image 3", color: .red, price: 249),
    Product(name: "YamChip", category: "Чипсы", image: "image 4", color: .green, price: 849),
    Product(name: "Чипсы яблочные", category: "Чипсы", image: "image 5", color: .blue, price: 839),
    Product(name: "Картоха", category: "Чипсы", image: "image 6", color: .brown, price: 199),
    Product(name: "Кола", category: "Напитки", image: "image 7", color: .red, price: 69),
    Product(name: "Сок Добрый", category: "Напитки", image: "image 8", color: .green, price: 219),
    Product(name: "Ананас", category: "Фрукты", image: "image 9", color: .yellow, price: 349),
    Product(name: "Апельсины", category: "Фрукты", image: "image 10", color: .orange, price: 209),
    Product(name: "Фундук", category: "Орехи", image: "image 11", color: .brown, price: 689),
    Product(name: "Джин", category: "Семечки", image: "image 12", color: .orange, price: 119),
    Product(name: "Прага", category: "Торты", image: "image 13", color: .brown, price: 469),
]
