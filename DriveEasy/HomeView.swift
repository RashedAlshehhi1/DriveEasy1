import SwiftUI
import MapKit

struct MapCarPin: Identifiable {
    let id = UUID()
    let vehicle: CatalogVehicle
    let coordinate: CLLocationCoordinate2D
}

struct HomeView: View {
    @Binding var selectedTab: Int
    
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 25.2048, longitude: 55.2708),
        span: MKCoordinateSpan(latitudeDelta: 0.18, longitudeDelta: 0.18)
    )
    
    @State private var selectedVehicle: CatalogVehicle? = nil
    
    let mapVehicles: [MapCarPin] = [
        MapCarPin(
            vehicle: CatalogVehicle(name: "Volkswagen Polo", category: "Economy", price: 45, rating: 4.5, reviewCount: 120, isFavorite: true, imageName: "polo"),
            coordinate: CLLocationCoordinate2D(latitude: 25.2048, longitude: 55.2708)
        ),
        MapCarPin(
            vehicle: CatalogVehicle(name: "Toyota RAV4", category: "SUV", price: 85, rating: 4.8, reviewCount: 95, isFavorite: false, imageName: "rav4"),
            coordinate: CLLocationCoordinate2D(latitude: 25.1972, longitude: 55.2744)
        ),
        MapCarPin(
            vehicle: CatalogVehicle(name: "Mercedes C-Class", category: "Luxury", price: 180, rating: 4.9, reviewCount: 64, isFavorite: true, imageName: "cclass"),
            coordinate: CLLocationCoordinate2D(latitude: 25.3223, longitude: 55.5136)
        ),
        MapCarPin(
            vehicle: CatalogVehicle(name: "Tesla Model 3", category: "Electric", price: 130, rating: 4.7, reviewCount: 88, isFavorite: false, imageName: "tesla3"),
            coordinate: CLLocationCoordinate2D(latitude: 25.0657, longitude: 55.1713)
        ),
        MapCarPin(
            vehicle: CatalogVehicle(name: "Nissan Patrol", category: "SUV", price: 220, rating: 4.9, reviewCount: 150, isFavorite: true, imageName: "patrol"),
            coordinate: CLLocationCoordinate2D(latitude: 25.2631, longitude: 55.2972)
        )
    ]
    
    var body: some View {
        NavigationStack {
            ZStack(alignment: .bottom) {
                Map(coordinateRegion: $region, annotationItems: mapVehicles) { carPin in
                    MapAnnotation(coordinate: carPin.coordinate) {
                        Button(action: {
                            withAnimation(.spring()) {
                                selectedVehicle = carPin.vehicle
                            }
                        }) {
                            VStack(spacing: 2) {
                                Image(systemName: "car.circle.fill")
                                    .font(.system(size: 32))
                                    .foregroundColor(selectedVehicle?.name == carPin.vehicle.name ? .blue : .gray)
                                    .background(Circle().fill(.white))
                                
                                Text("\(carPin.vehicle.price) AED")
                                    .font(.caption2)
                                    .fontWeight(.bold)
                                    .foregroundColor(.primary)
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 4)
                                    .background(Color(UIColor.systemBackground))
                                    .cornerRadius(8)
                                    .shadow(color: Color.black.opacity(0.15), radius: 4, x: 0, y: 2)
                            }
                        }
                    }
                }
                .ignoresSafeArea(edges: .top)
                
                VStack(spacing: 12) {
                    if let vehicle = selectedVehicle {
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
                                        .foregroundColor(.primary)
                                    
                                    Text("\(vehicle.category) • \(vehicle.price) AED / day")
                                        .font(.subheadline)
                                        .foregroundColor(.blue)
                                        .fontWeight(.semibold)
                                }
                                
                                Spacer()
                                
                                Text("Book Now")
                                    .font(.subheadline)
                                    .fontWeight(.bold)
                                    .foregroundColor(.white)
                                    .padding(.horizontal, 14)
                                    .padding(.vertical, 8)
                                    .background(Color.blue)
                                    .cornerRadius(10)
                            }
                            .padding()
                            .background(Color(UIColor.systemBackground))
                            .cornerRadius(16)
                            .shadow(color: Color.black.opacity(0.15), radius: 10, x: 0, y: 4)
                        }
                        .buttonStyle(PlainButtonStyle())
                        .padding(.horizontal)
                        .transition(.move(edge: .bottom).combined(with: .opacity))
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
            }
            .navigationTitle("Find Nearby Cars")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}
