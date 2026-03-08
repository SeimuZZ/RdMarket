import SwiftUI

struct Home: View {
    
    @State var selectedCategory = "Главная"
    @State private var showSideMenu = false

    @EnvironmentObject var cartManager: CartManager
    
    var body: some View {
        NavigationView {
            ZStack {
                VStack {
                    HStack {
                        Text("Меню магазина **RdMarket**")
                            .font(.system(size: 30))
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.top, -100)
                        
                        Spacer()
                        
                        Button(action: {
                            withAnimation {
                                showSideMenu.toggle()
                            }
                        }) {
                            Image(systemName: "line.3.horizontal")
                                .imageScale(.large)
                                .padding()
                                .frame(width: 70, height: 70)
                                .overlay(RoundedRectangle(cornerRadius: 50).stroke().opacity(0.4))
                                .padding(.top, -100)
                        }
                        .buttonStyle(PlainButtonStyle())
                        .foregroundColor(.black)
                    }
                    .padding(30)
                    
                    CategoryListView
                    
                    HStack {
                        Text("**Наш каталог товаров**")
                            .font(.system(size: 24))
                        
                        Spacer()
                        
                        NavigationLink {
                            CollectionView()
                                .environmentObject(cartManager)
                        } label: {
                            Image(systemName: "arrow.right")
                                .imageScale(.large)
                        }
                        .foregroundColor(.black)
                        
                    }
                    .padding(.horizontal, 30)
                    .padding(.vertical, 15)
                    
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack {
                            ForEach(productList, id: \.id) { item in
                                ProductCard(product: item)
                                    .environmentObject(cartManager)
                            }
                        }
                    }
                    .padding(.vertical, 0)
                }
                SideMenu(isShowing: $showSideMenu)
                    .environmentObject(cartManager)      
            }
        }
    }
    
    

    var CategoryListView: some View {
        HStack {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack {
                    Button {
                        selectedCategory = "Главная"
                    } label: {
                        HStack {
                            Image(systemName: "house.fill")
                                .foregroundColor(selectedCategory == "Главная" ? .yellow : .black)
                            
                            Text("Главная")
                        }
                        .padding(20)
                        .background(selectedCategory == "Главная" ? .black : .gray.opacity(0.1))
                        .foregroundColor(selectedCategory != "Главная" ? .black : .white)
                        .clipShape(Capsule())
                    }
                    
                    Button {
                        selectedCategory = "Категории"
                    } label: {
                        HStack {
                            NavigationLink(destination: CategoriesView()) {
                                Image(systemName: "archivebox")
                                    .foregroundColor(selectedCategory == "Категории" ? .yellow : .black)
                                
                                Text("Категории")
                            }
                        }
                        .padding(20)
                        .background(selectedCategory == "Категории" ? .black : .gray.opacity(0.1))
                        .foregroundColor(selectedCategory != "Категории" ? .black : .white)
                        .clipShape(Capsule())
                    }
                    
                    Button {
                        selectedCategory = "Корзина"
                    } label: {
                        HStack {
                            NavigationLink(destination: CartView()) {
                                Image(systemName: "trash")
                                    .foregroundColor(selectedCategory == "Корзина" ? .yellow : .black)
                                
                                Text("Корзина")
                            }
                        }
                        .padding(20)
                        .background(selectedCategory == "Корзина" ? .black : .gray.opacity(0.1))
                        .foregroundColor(selectedCategory != "Корзина" ? .black : .white)
                        .clipShape(Capsule())
                    }
                }
            }
        }
        .padding(.horizontal, 30)
    }
}

#Preview {
    Home()
        .environmentObject(CartManager())
}

struct ProductCard: View {
    var product: Product
    @EnvironmentObject var cartManager: CartManager
    
    var body: some View {
        ZStack(alignment: .bottomLeading) {
            product.color.opacity(0.13)     
                .clipShape(RoundedRectangle(cornerRadius: 58))
                
            Image(product.image)
                .resizable()
                .scaledToFit()
                .frame(width: 250, height: 250)
                .rotationEffect(Angle(degrees: 15))
                .offset(x: 50, y: -80)
                .shadow(color: .black.opacity(0.2), radius: 15, x: 8, y: 8)
            
            VStack(alignment: .leading, spacing: 16) {
                VStack(alignment: .leading, spacing: 8) {
                    Text(product.name)
                        .font(.system(size: 28, weight: .bold))
                        .foregroundColor(.primary)
                        .lineLimit(2)
                        .minimumScaleFactor(0.7)
                        .padding(.trailing, 40)
                    
                    Text(product.category.uppercased())
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(.white)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(product.color)
                        .clipShape(Capsule())
                }
                
                Spacer()
                
                HStack {
                    Text("\(product.price).99 ₽")
                        .font(.system(size: 24, weight: .semibold))
                        .foregroundColor(.primary)
                    
                    Spacer()
                    
                    Button {
                        cartManager.addToCart(product: product)
                    } label: {
                        HStack(spacing: 6) {
                            Image(systemName: "basket")
                            Text("В корзину")
                                .font(.system(size: 14, weight: .medium))
                        }
                        .frame(width: 120, height: 50)
                        .background(Color.black)
                        .foregroundColor(.white)
                        .clipShape(Capsule())
                    }
                }
                .padding(.horizontal, 16)
                .frame(maxWidth: .infinity)
                .frame(height: 60)
                .background(Color.white.opacity(0.9))
                .clipShape(RoundedRectangle(cornerRadius: 30))
            }
            .padding(24)
            .frame(width: 336, height: 422)
        }
        .frame(width: 336, height: 422)
        .padding(.leading, 20)
    }
}




struct SideMenu: View {
    @Binding var isShowing: Bool
    @State private var showUnavailableAlert = false
    @EnvironmentObject var cartManager: CartManager

    var body: some View {
        ZStack {
            if isShowing {
                Color.black.opacity(0.3)
                    .ignoresSafeArea()
                    .onTapGesture {
                        withAnimation {
                            isShowing = false
                        }
                    }
            }

            HStack {
                VStack(alignment: .leading, spacing: 20) {
                    HStack {
                        Text("Меню")
                            .font(.title.bold())
                            .foregroundColor(.black)

                        Spacer()

                        Button(action: {
                            withAnimation {
                                isShowing = false
                            }
                        }) {
                            Image(systemName: "xmark")
                                .foregroundColor(.black)
                        }
                    }
                    .padding(.top, 30)

                    MenuButton(icon: "house", text: "Главная") {
                        withAnimation {
                            isShowing = false
                        }
                    }
                
                    NavigationLink(destination: CategoriesView()) {
                        MenuButtonView(icon: "list.bullet", text: "Категории")
                    }
                                        
                    NavigationLink(destination: CartView().environmentObject(cartManager)) {
                        MenuButtonView(icon: "cart", text: "Корзина")
                    }
          
                    MenuButton(icon: "heart", text: "Избранное") {
                        showUnavailableAlert = true
                    }
             
                    MenuButton(icon: "person", text: "Профиль") {
                        showUnavailableAlert = true
                    }
       
                    MenuButton(icon: "gearshape", text: "Настройки") {
                        showUnavailableAlert = true
                    }

                    Spacer()
                }
                .padding(30)
                .frame(width: 270)
                .background(Color.white)
                .offset(x: isShowing ? 0 : -270)

                Spacer()
            }
        }
        .transition(.opacity)
        .animation(.easeInOut, value: isShowing)
        .alert(isPresented: $showUnavailableAlert) {
            Alert(
                title: Text("Временно недоступно"),
                message: Text("Данный раздел находится в разработке"),
                dismissButton: .default(Text("Закрыть"))
            )
        }
    }
}

struct MenuButtonView: View {
    let icon: String
    let text: String

    var body: some View {
        HStack(spacing: 15) {
            Image(systemName: icon)
                .frame(width: 24)

            Text(text)
                .font(.system(size: 18, weight: .medium))
        }
        .foregroundColor(.black)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.vertical, 12)
    }
}

struct MenuButton: View {
    let icon: String
    let text: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            MenuButtonView(icon: icon, text: text)
        }
    }
}
