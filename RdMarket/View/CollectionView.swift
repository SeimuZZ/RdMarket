import SwiftUI

struct CollectionView: View {
    
    @EnvironmentObject var cartManager: CartManager
    
    @Environment(\.presentationMode) var mode
    
    var body: some View {
        
        NavigationView {
            VStack {
                HStack {
                    Text("Каталог товаров **RdMarket**")
                        .font(.system(size: 30))
                        .padding(.trailing)
                    
                    Spacer()
                    
                    Button {
                        mode.wrappedValue.dismiss()
                    } label: {
                        Image(systemName: "arrow.left")
                            .imageScale(.large)
                            .padding()
                            .frame(width: 70, height: 70)
                            .overlay(RoundedRectangle(cornerRadius: 50).stroke().opacity(0.4))
                    }
                    .foregroundColor(.black)
                    
                }
                .padding(30)
                    
                ScrollView {
                    
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], content: {
                        ForEach(productList, id: \.id) { item in
                            SmallProductCard(product: item)
                                .environmentObject(cartManager)
                        }
                    })
                    .padding(.horizontal)
                    
                }
            }
        }
    }
}

#Preview {
    CollectionView()
        .environmentObject(CartManager())
}

struct SmallProductCard: View {
    var product: Product
    @EnvironmentObject var cartManager: CartManager

    var body: some View {
        ZStack(alignment: .bottomLeading) {
            product.color.opacity(0.13)
                .clipShape(RoundedRectangle(cornerRadius: 30))

            Image(product.image)
                .resizable()
                .scaledToFit()
                .frame(width: 140, height: 140)
                .rotationEffect(Angle(degrees: 15))
                .offset(x: 30, y: -40)
                .shadow(color: .black.opacity(0.1), radius: 5, x: 3, y: 3)

            VStack(alignment: .leading, spacing: 8) {
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(product.name)
                        .font(.system(size: 16, weight: .bold))
                        .lineLimit(2)
                        .minimumScaleFactor(0.8)
                        .foregroundColor(.primary)
                        .padding(.trailing, 30)

                    Text(product.category.uppercased())
                        .font(.system(size: 9, weight: .medium))
                        .foregroundColor(.white)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(product.color)
                        .clipShape(Capsule())
                }

                Spacer()

                HStack {
                    Text("\(product.price).99 ₽")
                        .font(.system(size: 14, weight: .semibold))

                    Spacer()

                    Button {
                        cartManager.addToCart(product: product)
                    } label: {
                        Image(systemName: "basket")
                            .font(.system(size: 12, weight: .bold))
                            .frame(width: 35, height: 35)
                            .background(Color.black)
                            .foregroundColor(.white)
                            .clipShape(Circle())
                    }
                }
                .padding(.horizontal, 8)
                .frame(height: 35)
                .frame(maxWidth: .infinity)
                .background(Color.white.opacity(0.9))
                .clipShape(Capsule())
            }
            .padding(12)
            .frame(width: 170, height: 215)
        }
        .frame(width: 170, height: 215)
    }
}

