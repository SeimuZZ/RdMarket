import SwiftUI

struct CategoriesView: View {
    
    @EnvironmentObject var cartManager: CartManager
    
    @Environment(\.presentationMode) var mode
    
    var body: some View {
        NavigationView {
                VStack {
                    HStack {
                        Text("Список категорий **RdMarket**")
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
                            ForEach(categoriesList, id: \.id) { item in
                                SmallCategoriesCard(categories: item)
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
    CategoriesView()
        .environmentObject(CartManager())
}

struct SmallCategoriesCard: View {
    var categories: Categories
    @EnvironmentObject var cartManager: CartManager

    var body: some View {
        
        ZStack(alignment: .bottomLeading) {
            categories.color.opacity(0.13)
                .clipShape(RoundedRectangle(cornerRadius: 30))

            Image(categories.image)
                .resizable()
                .scaledToFit()
                .frame(width: 120, height: 120)
                .rotationEffect(Angle(degrees: 15))
                .offset(x: 40, y: -40)
                .shadow(color: .black.opacity(0.1), radius: 5, x: 3, y: 3)

            VStack(alignment: .leading) {
                Spacer()

                Text(categories.category.uppercased())
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(.white)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                    .background(
                        LinearGradient(
                            gradient: Gradient(colors: [categories.color, categories.color.opacity(0.8)]),
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    .shadow(color: .black.opacity(0.2), radius: 3, x: 0, y: 2)
            }
            .padding(16)
            .frame(width: 170, height: 215)
        }
        .frame(width: 170, height: 215)
        .overlay(
            RoundedRectangle(cornerRadius: 30)
                .stroke(categories.color.opacity(0.3), lineWidth: 1)
        )
    }
}

