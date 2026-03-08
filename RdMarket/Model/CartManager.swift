import SwiftUI
import Combine

class CartManager: ObservableObject {
    @Published private(set) var products: [Product] = []
    @Published private(set) var productCounts: [UUID: Int] = [:]
    @Published private(set) var total: Double = 0.0

    func addToCart(product: Product) {
        if let count = productCounts[product.id] {
            productCounts[product.id] = count + 1
        } else {
            products.append(product)
            productCounts[product.id] = 1
        }
        recalculateTotal()
    }

    func removeFromCart() {
        products.removeAll()
        productCounts.removeAll()
        total = 0
    }

    func removeProduct(at index: Int) {
        guard products.indices.contains(index) else { return }
        let product = products[index]

        if let count = productCounts[product.id], count > 1 {
            productCounts[product.id] = count - 1
        } else {
            products.remove(at: index)
            productCounts.removeValue(forKey: product.id)
        }
        recalculateTotal()
    }

    private func recalculateTotal() {
        total = products.reduce(0) { result, product in
            result + (Double(product.price) + 0.99) * Double(productCounts[product.id] ?? 1)
        }
    }

    func count(for product: Product) -> Int {
        return productCounts[product.id] ?? 1
    }

    func contains(product: Product) -> Bool {
        return productCounts[product.id] != nil
    }
}