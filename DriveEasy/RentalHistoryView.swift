import SwiftUI

// نموذج سجل التأجير
struct RentalHistoryItem: Identifiable {
    let id = UUID()
    let vehicleName: String
    let category: String
    let imageName: String
    let startDate: String
    let endDate: String
    let totalAmount: Int
    let status: String // Completed, Active, Cancelled
}

struct RentalHistoryView: View {
    // The rental information
    let history: [RentalHistoryItem] = [
        RentalHistoryItem(
            vehicleName: "Volkswagen Polo",
            category: "Economy",
            imageName: "polo",
            startDate: "01 Dec 2026",
            endDate: "03 Dec 2026",
            totalAmount: 90,
            status: "Active"
        ),
        RentalHistoryItem(
            vehicleName: "Toyota RAV4",
            category: "SUV",
            imageName: "rav4",
            startDate: "18 Nov 2026",
            endDate: "20 Nov 2026",
            totalAmount: 170,
            status: "Completed"
        ),
        RentalHistoryItem(
            vehicleName: "Mercedes C-Class",
            category: "Luxury",
            imageName: "cclass",
            startDate: "05 Nov 2026",
            endDate: "08 Nov 2026",
            totalAmount: 540,
            status: "Completed"
        )
    ]
    
    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(spacing: 16) {
                ForEach(history) { item in
                    VStack(alignment: .leading, spacing: 12) {
                        
                        // MARK: - Header (Date & Status)
                        HStack {
                            Text("\(item.startDate) – \(item.endDate)")
                                .font(.caption)
                                .fontWeight(.semibold)
                                .foregroundColor(.gray)
                            
                            Spacer()
                            
                            Text(item.status)
                                .font(.caption2)
                                .fontWeight(.bold)
                                .padding(.horizontal, 10)
                                .padding(.vertical, 4)
                                .background(item.status == "Active" ? Color.green.opacity(0.15) : Color.blue.opacity(0.15))
                                .foregroundColor(item.status == "Active" ? .green : .blue)
                                .cornerRadius(8)
                        }
                        
                        Divider()
                        
                        // MARK: - Vehicle Details
                        HStack(spacing: 15) {
                            VehicleImageView(imageName: item.imageName)
                                .frame(width: 70, height: 50)
                                .padding(6)
                                .background(Color(UIColor.systemGray6))
                                .cornerRadius(10)
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text(item.vehicleName)
                                    .font(.headline)
                                
                                Text(item.category)
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                            }
                            
                            Spacer()
                            
                            VStack(alignment: .trailing, spacing: 2) {
                                Text("\(item.totalAmount) AED")
                                    .font(.headline)
                                    .foregroundColor(.blue)
                                
                                Text("Total Paid")
                                    .font(.caption2)
                                    .foregroundColor(.gray)
                            }
                        }
                    }
                    .padding()
                    .background(Color(UIColor.systemBackground))
                    .cornerRadius(16)
                    .shadow(color: Color.black.opacity(0.06), radius: 6, x: 0, y: 3)
                    .padding(.horizontal)
                }
            }
            .padding(.top, 15)
            .padding(.bottom, 20)
        }
        .navigationTitle("Rental History")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        RentalHistoryView()
    }
}
