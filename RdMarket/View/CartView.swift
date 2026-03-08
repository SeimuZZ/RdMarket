import SwiftUI

struct CartView: View {
    
    @EnvironmentObject var cartManager: CartManager
    @Environment(\.presentationMode) var mode
    @State private var showPaymentAlert = false
    @State private var showClearCartConfirmation = false

    var body: some View {
        NavigationView {
            VStack {
                HStack {
                    HStack(alignment: .bottom, spacing: 8) {
                        Text("Корзина")
                            .font(.system(size: 30))

                        Text("\(cartManager.products.count) шт.")
                            .font(.system(size: 14))
                            .foregroundColor(.gray)
                            .padding(.bottom, 4)
                    }
                    .padding(.trailing)

                    Spacer()

                    Button {
                        showClearCartConfirmation = true
                    } label: {
                        Image(systemName: "trash")
                            .imageScale(.large)
                            .padding()
                            .frame(width: 70, height: 70)
                            .background(.yellow.opacity(0.5))
                            .clipShape(Capsule())
                    }
                    .foregroundColor(.black)
                    .alert(isPresented: $showClearCartConfirmation) {
                        Alert(
                            title: Text("Очистить корзину?"),
                            message: Text("Все товары будут удалены"),
                            primaryButton: .destructive(Text("Очистить")) {
                                cartManager.removeFromCart()
                            },
                            secondaryButton: .cancel(Text("Отмена"))
                        )
                    }

                    Button {
                        mode.wrappedValue.dismiss()
                    } label: {
                        Image(systemName: "arrow.left")
                            .imageScale(.large)
                            .padding()
                            .frame(width: 70, height: 70)
                            .overlay(RoundedRectangle(cornerRadius: 50).stroke().opacity(0.4))
                    }
                    .foregroundStyle(.black)
                }
                .padding(30)

                if cartManager.products.isEmpty {
                    EmptyCartView(mode: _mode)
                } else {
                    ProductsListView(cartManager: cartManager, showPaymentAlert: $showPaymentAlert)
                }

                Spacer()
            }
        }
        .navigationBarHidden(true)
    }
}

struct EmptyCartView: View {
    @Environment(\.presentationMode) var mode

    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "cart.fill")
                .font(.system(size: 60))
                .foregroundColor(.gray.opacity(0.3))

            Text("Ваша корзина пуста")
                .font(.title2)
                .fontWeight(.semibold)

            Text("Перейдите в каталог, чтобы добавить товары")
                .font(.subheadline)
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)

            Button {
                mode.wrappedValue.dismiss()
            } label: {
                Text("Перейти к покупкам")
                    .frame(width: 250, height: 60)
                    .background(.yellow.opacity(0.5))
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(.black)
                    .clipShape(Capsule())
            }
            .padding(.top, 20)
        }
        .frame(maxHeight: .infinity)
    }
}

struct ProductsListView: View {
    @ObservedObject var cartManager: CartManager
    @Binding var showPaymentAlert: Bool

    var body: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                ForEach(Array(cartManager.products.enumerated()), id: \.element.id) { index, product in
                    SwipeToDeleteCartItem(
                        product: product,
                        index: index,
                        count: cartManager.count(for: product)
                    )
                    .environmentObject(cartManager)
                    .transition(.slide)
                }
            }
            .padding(.horizontal)
        }
        .frame(maxHeight: cartManager.products.count > 3 ? 300 : nil)
        .animation(.default, value: cartManager.products.count)

        Group {
            VStack(alignment: .leading) {
                HStack {
                    Text("Сумма доставки:")
                    Spacer()

                    if cartManager.total >= 1000 {
                        Text("0 ₽")
                            .font(.system(size: 24, weight: .semibold))
                            .foregroundColor(.green)
                    } else {
                        VStack(alignment: .trailing) {
                            Text("149.99 ₽")
                                .font(.system(size: 24, weight: .semibold))
                            Text("Бесплатно от 1 000 ₽")
                                .font(.system(size: 12))
                                .foregroundColor(.gray)
                        }
                    }
                }

                Divider()

                Text("Общая сумма:")
                    .font(.system(size: 24))

                let deliveryCost = cartManager.total >= 1000 ? 0.0 : 149.99
                let totalWithDelivery = cartManager.total + deliveryCost

                Text("\(totalWithDelivery.formattedWithSeparator()) ₽")
                    .font(.system(size: 24, weight: .semibold))
            }
            .padding(30)
            .frame(maxWidth: .infinity)
            .background(.yellow.opacity(0.5))
            .clipShape(.rect(cornerRadius: 30))
            .padding()

            Button {
                showPaymentAlert = true
            } label: {
                Text("Произвести оплату")
                    .frame(maxWidth: .infinity)
                    .frame(height: 80)
                    .background(.yellow.opacity(0.5))
                    .font(.system(size: 20, weight: .semibold))
                    .foregroundColor(.black)
                    .clipShape(Capsule())
                    .padding()
            }
            .alert(isPresented: $showPaymentAlert) {
                Alert(
                    title: Text("Временно недоступно"),
                    message: Text("Функция оплаты временно недоступна. Пожалуйста, попробуйте позже."),
                    dismissButton: .default(Text("OK"))
                )
            }
        }
    }
}

struct SwipeToDeleteCartItem: View {
    let product: Product
    let index: Int
    let count: Int

    @EnvironmentObject var cartManager: CartManager
    @State private var offset: CGFloat = 0
    @State private var isSwiped = false
    @State private var shouldRemove = false

    private let deleteButtonWidth: CGFloat = 80

    var body: some View {
        ZStack {
            if offset < 0 {
                HStack {
                    
                    Spacer()
                    
                    Button(action: deleteItem) {
                        Image(systemName: "trash")
                            .font(.system(size: 16, weight: .bold))
                            .foregroundColor(.white)
                            .frame(width: 40, height: 40)
                            .background(Color.red)
                            .clipShape(Circle())
                            .padding(.trailing, 15)
                    }
                }
            }

            CartProductCard(product: product, count: count)
                .background(Color.white)
                .offset(x: offset)
                .opacity(shouldRemove ? 0 : 1)
                .offset(y: shouldRemove ? -50 : 0)
                .zIndex(1)
                .gesture(
                    DragGesture()
                        .onChanged { gesture in
                            let translation = gesture.translation.width
                            if translation < 0 {
                                offset = translation
                                isSwiped = abs(translation) > deleteButtonWidth
                            }
                        }
                        .onEnded { _ in
                            if isSwiped {
                                deleteItem()
                            } else {
                                withAnimation(.spring()) {
                                    offset = 0
                                }
                            }
                        }
                )
        }
        .frame(height: 80)
        .animation(.spring(), value: offset)
        .animation(.easeInOut(duration: 0.3), value: shouldRemove)
    }

    private func deleteItem() {
        if cartManager.count(for: product) > 1 {
            withAnimation(.spring()) {
                offset = 0
            }
            cartManager.removeProduct(at: index)
        } else {
            withAnimation(.easeInOut(duration: 0.3)) {
                shouldRemove = true
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                cartManager.removeProduct(at: index)
            }
        }
    }
}

struct CartProductCard: View {
    
    var product: Product
    var count: Int

    var body: some View {
        HStack(alignment: .center, spacing: 20) {
            Image(product.image)
                .resizable()
                .scaledToFit()
                .padding()
                .frame(width: 80, height: 80)
                .background(.gray.opacity(0.1))
                .clipShape(Circle())

            VStack(alignment: .leading, content: {
                Text("\(product.name)")
                    .font(.headline)

                Text(product.category)
                    .font(.callout)
                    .opacity(0.5)
            })

            Spacer()

            VStack(alignment: .trailing) {
                Text("\(product.price).99 ₽")
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(.yellow.opacity(0.5))
                    .clipShape(Capsule())

                Text("\(count) шт.")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
        }
    }
}

#Preview {
    CartView()
        .environmentObject(CartManager())
}
