import SwiftUI

// MARK: - Vehicle Model
struct CatalogVehicle: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let category: String
    let price: Int
    let rating: Double
    let reviewCount: Int
    var isFavorite: Bool
    let imageName: String
}

// MARK: - Custom Vehicle Image Component
struct VehicleImageView: View {
    let imageName: String
    
    var body: some View {
        // check if the image is there
        if UIImage(named: imageName) != nil {
            Image(imageName)
                .resizable()
                .scaledToFit()
        } else {
            // if there is no image it will show car logo
            Image(systemName: "car.fill")
                .resizable()
                .scaledToFit()
                .foregroundColor(.blue)
        }
    }
}
