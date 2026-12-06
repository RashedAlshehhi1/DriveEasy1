import SwiftUI

struct BookingConfirmationView: View {
    let vehicle: CatalogVehicle
    let totalAmount: Int
    
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 25) {
                Spacer()
                
                // MARK: - Success Icon
                Image(systemName: "checkmark.circle.fill")
                    .font(.system(size: 85))
                    .foregroundColor(.green)
                
                VStack(spacing: 8) {
                    Text("Booking Confirmed!")
                        .font(.title)
                        .fontWeight(.bold)
                    
                    Text("Your reservation for \(vehicle.name) has been placed successfully.")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 30)
                }
                
                // MARK: - Summary Details Card
                VStack(spacing: 14) {
                    HStack {
                        Text("Vehicle")
                            .foregroundColor(.gray)
                        Spacer()
                        Text(vehicle.name)
                            .fontWeight(.semibold)
                    }
                    Divider()
                    HStack {
                        Text("Total Amount")
                            .foregroundColor(.gray)
                        Spacer()
                        Text("\(totalAmount) AED")
                            .fontWeight(.bold)
                            .foregroundColor(.blue)
                    }
                    Divider()
                    HStack {
                        Text("Booking Reference")
                            .foregroundColor(.gray)
                        Spacer()
                        Text("#DE-\(Int.random(in: 10000...99999))")
                            .font(.callout)
                            .fontWeight(.semibold)
                    }
                }
                .padding()
                .background(Color(UIColor.systemGray6))
                .cornerRadius(16)
                .padding(.horizontal, 30)
                
                Spacer()
                
                // MARK: - Action Buttons
                VStack(spacing: 12) {
                    NavigationLink(destination: CarConnectionView()) {
                        HStack {
                            Image(systemName: "key.fill")
                            Text("Use Digital Key")
                        }
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(Color.blue)
                        .cornerRadius(15)
                    }
                    
                    Button(action: {
                        dismiss()
                    }) {
                        Text("Back to Home")
                            .font(.headline)
                            .foregroundColor(.blue)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(Color(UIColor.systemGray6))
                            .cornerRadius(15)
                    }
                }
                .padding(.horizontal, 30)
                .padding(.bottom, 20)
            }
            .navigationBarHidden(true)
        }
    }
}

#Preview {
    BookingConfirmationView(
        vehicle: CatalogVehicle(name: "Toyota RAV4", category: "SUV", price: 85, rating: 4.8, reviewCount: 95, isFavorite: false, imageName: "rav4"),
        totalAmount: 255
    )
}
