import SwiftUI

struct CatalogeListView: View {
    @Binding var selectedTab: Int
    
    @State private var searchText = ""
    @State private var selectedCategory = "All"
    
    let categories = ["All", "Economy", "Sedan", "SUV", "Luxury", "Electric"]
    
    @State private var vehicles = [
        CatalogVehicle(name: "Volkswagen Polo", category: "Economy", price: 45, rating: 4.5, reviewCount: 120, isFavorite: true, imageName: "polo"),
        CatalogVehicle(name: "Ford Fiesta", category: "Economy", price: 40, rating: 4.2, reviewCount: 85, isFavorite: false, imageName: "fiesta"),
        CatalogVehicle(name: "Honda Civic", category: "Sedan", price: 65, rating: 4.8, reviewCount: 210, isFavorite: false, imageName: "civic"),
        CatalogVehicle(name: "Toyota RAV4", category: "SUV", price: 85, rating: 4.7, reviewCount: 150, isFavorite: true, imageName: "rav4"),
        CatalogVehicle(name: "Tesla Model 3", category: "Electric", price: 130, rating: 4.7, reviewCount: 88, isFavorite: false, imageName: "tesla3"),
        CatalogVehicle(name: "Mercedes C-Class", category: "Luxury", price: 180, rating: 4.9, reviewCount: 64, isFavorite: true, imageName: "cclass"),
        CatalogVehicle(name: "Nissan Patrol", category: "SUV", price: 220, rating: 4.9, reviewCount: 150, isFavorite: true, imageName: "patrol")
    ]
    
    var filteredVehicles: [CatalogVehicle] {
        if selectedCategory == "All" {
            return vehicles
        } else {
            return vehicles.filter { $0.category == selectedCategory }
        }
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                
                HStack {
                    Button(action: {}) {
                        Image(systemName: "chevron.left")
                            .font(.title3)
                            .foregroundColor(.primary)
                    }
                    Spacer()
                    Text("Catalog")
                        .font(.headline)
                        .fontWeight(.bold)
                    Spacer()
                    Button(action: {}) {
                        Image(systemName: "slider.horizontal.3")
                            .font(.title3)
                            .foregroundColor(.primary)
                    }
                }
                .padding(.horizontal)
                .padding(.top, 10)
                .padding(.bottom, 15)
                
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.gray)
                    TextField("Search vehicles...", text: $searchText)
                }
                .padding(10)
                .background(Color(UIColor.systemGray6))
                .cornerRadius(10)
                .padding(.horizontal)
                
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        ForEach(categories, id: \.self) { category in
                            Button(action: {
                                selectedCategory = category
                            }) {
                                Text(category)
                                    .font(.subheadline)
                                    .fontWeight(.semibold)
                                    .padding(.horizontal, 20)
                                    .padding(.vertical, 8)
                                    .background(selectedCategory == category ? Color.blue : Color(UIColor.systemGray6))
                                    .foregroundColor(selectedCategory == category ? .white : .primary)
                                    .cornerRadius(20)
                            }
                        }
                    }
                    .padding(.horizontal)
                    .padding(.vertical, 15)
                }
                
                ScrollView(.vertical, showsIndicators: false) {
                    VStack(spacing: 16) {
                        ForEach(filteredVehicles) { vehicle in
                            NavigationLink(destination: VehicleDetailsView(vehicle: vehicle)) {
                                VehicleRowView(vehicle: vehicle)
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                    }
                    .padding(.horizontal)
                    .padding(.bottom, 20)
                }
                
                Divider()
                HStack {
                    Button(action: { selectedTab = 0 }) {
                        VStack(spacing: 4) {
                            Image(systemName: "house.fill")
                            Text("Home").font(.caption2)
                        }
                        .foregroundColor(selectedTab == 0 ? .blue : .gray)
                    }
                    Spacer()
                    Button(action: { selectedTab = 1 }) {
                        VStack(spacing: 4) {
                            Image(systemName: "list.bullet.rectangle.portrait")
                            Text("Catalog").font(.caption2)
                        }
                        .foregroundColor(selectedTab == 1 ? .blue : .gray)
                    }
                    Spacer()
                    Button(action: { selectedTab = 2 }) {
                        VStack(spacing: 4) {
                            Image(systemName: "magnifyingglass")
                            Text("Search").font(.caption2)
                        }
                        .foregroundColor(selectedTab == 2 ? .blue : .gray)
                    }
                    Spacer()
                    Button(action: { selectedTab = 3 }) {
                        VStack(spacing: 4) {
                            Image(systemName: "person.fill")
                            Text("Profile").font(.caption2)
                        }
                        .foregroundColor(selectedTab == 3 ? .blue : .gray)
                    }
                }
                .padding(.horizontal, 30)
                .padding(.top, 8)
                .padding(.bottom, 5)
                .background(Color(UIColor.systemBackground))
            }
            .navigationBarHidden(true)
        }
    }
}

struct VehicleRowView: View {
    let vehicle: CatalogVehicle
    
    var body: some View {
        HStack(spacing: 15) {
            ZStack {
                Rectangle()
                    .fill(Color(UIColor.systemGray5))
                    .frame(width: 110, height: 80)
                    .cornerRadius(10)
                
                VehicleImageView(imageName: vehicle.imageName)
                    .frame(width: 90, height: 60)
            }
            
            VStack(alignment: .leading, spacing: 6) {
                Text(vehicle.name)
                    .font(.headline)
                    .lineLimit(1)
                
                Text(vehicle.category)
                    .font(.caption)
                    .foregroundColor(.secondary)
                
                HStack(spacing: 4) {
                    Image(systemName: "star.fill")
                        .font(.caption)
                        .foregroundColor(.yellow)
                    Text(String(format: "%.1f", vehicle.rating))
                        .font(.caption)
                        .fontWeight(.bold)
                    Text("(\(vehicle.reviewCount))")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
                
                Text("\(vehicle.price) AED / day")
                    .font(.subheadline)
                    .fontWeight(.bold)
                    .foregroundColor(.blue)
            }
            
            Spacer()
            
            VStack {
                Button(action: {}) {
                    Image(systemName: vehicle.isFavorite ? "heart.fill" : "heart")
                        .foregroundColor(vehicle.isFavorite ? .red : .gray)
                        .font(.title3)
                }
                Spacer()
            }
        }
        .padding()
        .background(Color(UIColor.systemBackground))
        .cornerRadius(15)
        .shadow(color: Color.black.opacity(0.08), radius: 8, x: 0, y: 4)
    }
}

#Preview {
    CatalogeListView(selectedTab: .constant(1))
}
