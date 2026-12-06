import SwiftUI

struct SearchView: View {
    @Binding var selectedTab: Int
    @State private var searchText = ""
    @State private var selectedCategory = "All"
    @State private var maxPrice: Double = 300
    
    let categories = ["All", "Economy", "Sedan", "SUV", "Luxury", "Electric"]
    
    let allVehicles = [
        CatalogVehicle(name: "Volkswagen Polo", category: "Economy", price: 45, rating: 4.5, reviewCount: 120, isFavorite: true, imageName: "polo"),
        CatalogVehicle(name: "Ford Fiesta", category: "Economy", price: 40, rating: 4.2, reviewCount: 85, isFavorite: false, imageName: "fiesta"),
        CatalogVehicle(name: "Honda Civic", category: "Sedan", price: 65, rating: 4.8, reviewCount: 210, isFavorite: false, imageName: "civic"),
        CatalogVehicle(name: "Toyota RAV4", category: "SUV", price: 85, rating: 4.7, reviewCount: 150, isFavorite: true, imageName: "rav4"),
        CatalogVehicle(name: "Tesla Model 3", category: "Electric", price: 130, rating: 4.7, reviewCount: 88, isFavorite: false, imageName: "tesla3"),
        CatalogVehicle(name: "Mercedes C-Class", category: "Luxury", price: 180, rating: 4.9, reviewCount: 64, isFavorite: true, imageName: "cclass"),
        CatalogVehicle(name: "Nissan Patrol", category: "SUV", price: 220, rating: 4.9, reviewCount: 150, isFavorite: true, imageName: "patrol")
    ]
    
    var filteredVehicles: [CatalogVehicle] {
        allVehicles.filter { vehicle in
            let matchesSearch = searchText.isEmpty || vehicle.name.localizedCaseInsensitiveContains(searchText)
            let matchesCategory = selectedCategory == "All" || vehicle.category == selectedCategory
            let matchesPrice = Double(vehicle.price) <= maxPrice
            return matchesSearch && matchesCategory && matchesPrice
        }
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.gray)
                    TextField("Search car model or brand...", text: $searchText)
                    if !searchText.isEmpty {
                        Button(action: { searchText = "" }) {
                            Image(systemName: "xmark.circle.fill")
                                .foregroundColor(.gray)
                        }
                    }
                }
                .padding(12)
                .background(Color(UIColor.systemGray6))
                .cornerRadius(12)
                .padding(.horizontal)
                .padding(.top, 10)
                
                ScrollView(.vertical, showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 20) {
                        VStack(alignment: .leading, spacing: 10) {
                            Text("Categories")
                                .font(.headline)
                                .padding(.horizontal)
                            
                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 10) {
                                    ForEach(categories, id: \.self) { category in
                                        Button(action: { selectedCategory = category }) {
                                            Text(category)
                                                .font(.subheadline)
                                                .fontWeight(.semibold)
                                                .padding(.horizontal, 16)
                                                .padding(.vertical, 8)
                                                .background(selectedCategory == category ? Color.blue : Color(UIColor.systemGray6))
                                                .foregroundColor(selectedCategory == category ? .white : .primary)
                                                .cornerRadius(20)
                                        }
                                    }
                                }
                                .padding(.horizontal)
                            }
                        }
                        .padding(.top, 15)
                        
                        VStack(alignment: .leading, spacing: 8) {
                            HStack {
                                Text("Max Price Per Day")
                                    .font(.headline)
                                Spacer()
                                Text("\(Int(maxPrice)) AED")
                                    .font(.subheadline)
                                    .fontWeight(.bold)
                                    .foregroundColor(.blue)
                            }
                            
                            Slider(value: $maxPrice, in: 30...300, step: 5)
                                .tint(.blue)
                        }
                        .padding(.horizontal)
                        
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Available Vehicles (\(filteredVehicles.count))")
                                .font(.headline)
                                .padding(.horizontal)
                            
                            if filteredVehicles.isEmpty {
                                VStack(spacing: 10) {
                                    Image(systemName: "car.fill")
                                        .font(.system(size: 40))
                                        .foregroundColor(.gray)
                                    Text("No vehicles match your search")
                                        .foregroundColor(.gray)
                                }
                                .frame(maxWidth: .infinity)
                                .padding(.top, 30)
                            } else {
                                ForEach(filteredVehicles) { vehicle in
                                    NavigationLink(destination: VehicleDetailsView(vehicle: vehicle)) {
                                        HStack(spacing: 15) {
                                            VehicleImageView(imageName: vehicle.imageName)
                                                .frame(width: 50, height: 40)
                                                .padding(8)
                                                .background(Color(UIColor.systemGray6))
                                                .cornerRadius(10)
                                            
                                            VStack(alignment: .leading, spacing: 4) {
                                                Text(vehicle.name)
                                                    .font(.headline)
                                                Text(vehicle.category)
                                                    .font(.subheadline)
                                                    .foregroundColor(.secondary)
                                            }
                                            
                                            Spacer()
                                            
                                            VStack(alignment: .trailing, spacing: 4) {
                                                Text("\(vehicle.price) AED")
                                                    .font(.headline)
                                                    .foregroundColor(.blue)
                                                Text("/ day")
                                                    .font(.caption)
                                                    .foregroundColor(.gray)
                                            }
                                        }
                                        .padding()
                                        .background(Color(UIColor.systemBackground))
                                        .cornerRadius(12)
                                        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
                                        .padding(.horizontal)
                                    }
                                    .buttonStyle(PlainButtonStyle())
                                }
                            }
                        }
                    }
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
            .navigationTitle("Search & Filter")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}
