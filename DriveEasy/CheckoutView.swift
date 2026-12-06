import SwiftUI

struct CheckoutView: View {
    let vehicle: CatalogVehicle
    
    @State private var rentalDays: Int = 3
    @State private var includeInsurance: Bool = true
    @State private var selectedPaymentMethod = "Apple Pay"
    
    var totalAmount: Int {
        let basePrice = vehicle.price * rentalDays
        let insuranceFee = includeInsurance ? (15 * rentalDays) : 0
        return basePrice + insuranceFee
    }
    
    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(alignment: .leading, spacing: 20) {
                
                // MARK: - Vehicle Card
                HStack(spacing: 15) {
                    VehicleImageView(imageName: vehicle.imageName)
                        .frame(width: 80, height: 60)
                        .padding(6)
                        .background(Color(UIColor.systemGray6))
                        .cornerRadius(10)
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text(vehicle.name)
                            .font(.headline)
                        Text("\(vehicle.category) • \(vehicle.price) AED / day")
                            .font(.subheadline)
                            .foregroundColor(.blue)
                    }
                }
                .padding()
                .background(Color(UIColor.systemBackground))
                .cornerRadius(15)
                .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
                .padding(.horizontal)
                .padding(.top, 10)
                
                // MARK: - Duration Stepper
                VStack(alignment: .leading, spacing: 10) {
                    Text("Rental Duration")
                        .font(.headline)
                    
                    Stepper(value: $rentalDays, in: 1...30) {
                        HStack {
                            Text("\(rentalDays) \(rentalDays == 1 ? "Day" : "Days")")
                                .fontWeight(.semibold)
                            Spacer()
                            Text("\(vehicle.price * rentalDays) AED")
                                .foregroundColor(.gray)
                        }
                    }
                }
                .padding()
                .background(Color(UIColor.systemBackground))
                .cornerRadius(15)
                .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
                .padding(.horizontal)
                
                // MARK: - Insurance Toggle
                VStack(alignment: .leading, spacing: 10) {
                    Text("Protection & Insurance")
                        .font(.headline)
                    
                    Toggle(isOn: $includeInsurance) {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Full Coverage Insurance")
                                .fontWeight(.medium)
                            Text("15 AED / day")
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                    }
                }
                .padding()
                .background(Color(UIColor.systemBackground))
                .cornerRadius(15)
                .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
                .padding(.horizontal)
                
                // MARK: - Summary Breakdown
                VStack(alignment: .leading, spacing: 12) {
                    Text("Payment Summary")
                        .font(.headline)
                    
                    HStack {
                        Text("Rental (\(rentalDays) days)")
                            .foregroundColor(.gray)
                        Spacer()
                        Text("\(vehicle.price * rentalDays) AED")
                    }
                    
                    if includeInsurance {
                        HStack {
                            Text("Full Insurance")
                                .foregroundColor(.gray)
                            Spacer()
                            Text("\(15 * rentalDays) AED")
                        }
                    }
                    
                    Divider()
                    
                    HStack {
                        Text("Total")
                            .font(.headline)
                        Spacer()
                        Text("\(totalAmount) AED")
                            .font(.title3)
                            .fontWeight(.bold)
                            .foregroundColor(.blue)
                    }
                }
                .padding()
                .background(Color(UIColor.systemBackground))
                .cornerRadius(15)
                .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
                .padding(.horizontal)
                
                // MARK: - Confirm Button
                NavigationLink(destination: BookingConfirmationView(vehicle: vehicle, totalAmount: totalAmount)) {
                    Text("Confirm & Pay \(totalAmount) AED")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(Color.blue)
                        .cornerRadius(15)
                }
                .padding(.horizontal)
                .padding(.bottom, 30)
            }
        }
        .navigationTitle("Checkout")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Preview Provider with imageName
struct CheckoutView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            CheckoutView(vehicle: CatalogVehicle(
                name: "Volkswagen Polo",
                category: "Economy",
                price: 45,
                rating: 4.5,
                reviewCount: 120,
                isFavorite: true,
                imageName: "polo"
            ))
        }
    }
}
