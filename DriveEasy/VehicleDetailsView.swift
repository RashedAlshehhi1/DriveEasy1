import SwiftUI

struct VehicleDetailsView: View {
    let vehicle: CatalogVehicle
    
    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(alignment: .leading, spacing: 20) {
                // MARK: - Hero Image Section
                ZStack {
                    Rectangle()
                        .fill(Color(UIColor.systemGray6))
                        .frame(height: 220)
                        .cornerRadius(20)
                    
                    VehicleImageView(imageName: vehicle.imageName)
                        .frame(height: 160)
                        .padding()
                }
                .padding(.horizontal)
                
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text(vehicle.name)
                            .font(.title)
                            .fontWeight(.bold)
                        Spacer()
                        Text("\(vehicle.price) AED / day")
                            .font(.title3)
                            .fontWeight(.bold)
                            .foregroundColor(.blue)
                    }
                    
                    HStack(spacing: 4) {
                        Image(systemName: "star.fill")
                            .foregroundColor(.yellow)
                        Text(String(format: "%.1f", vehicle.rating))
                            .fontWeight(.bold)
                        Text("(\(vehicle.reviewCount) reviews)")
                            .foregroundColor(.gray)
                        Text("• \(vehicle.category)")
                            .foregroundColor(.secondary)
                    }
                    .font(.subheadline)
                }
                .padding(.horizontal)
                
                Divider()
                    .padding(.horizontal)
                
                // MARK: - Features Block
                VStack(alignment: .leading, spacing: 12) {
                    Text("Features")
                        .font(.headline)
                    
                    HStack(spacing: 20) {
                        FeatureBadge(icon: "person.2.fill", text: "5 Seats")
                        FeatureBadge(icon: "fuelpump.fill", text: "Petrol")
                        FeatureBadge(icon: "gearshape.fill", text: "Automatic")
                    }
                }
                .padding(.horizontal)
                
                Spacer(minLength: 30)
                
                // MARK: - Book Action
                NavigationLink(destination: CheckoutView(vehicle: vehicle)) {
                    Text("Proceed to Checkout")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(Color.blue)
                        .cornerRadius(15)
                }
                .padding(.horizontal)
                .padding(.bottom, 20)
            }
        }
        .navigationTitle(vehicle.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct FeatureBadge: View {
    let icon: String
    let text: String
    
    var body: some View {
        HStack(spacing: 6) {
            Image(systemName: icon)
                .foregroundColor(.blue)
            Text(text)
                .font(.caption)
                .fontWeight(.semibold)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(Color(UIColor.systemGray6))
        .cornerRadius(10)
    }
}
