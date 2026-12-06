import SwiftUI

struct ProfileView: View {
    @Binding var selectedTab: Int
    
    @AppStorage("isDarkMode") private var isDarkMode = false
    @AppStorage("isLoggedIn") private var isLoggedIn = true
    @State private var showLogoutAlert = false
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                ScrollView(.vertical, showsIndicators: false) {
                    VStack(spacing: 25) {
                        
                        // MARK: - User Header
                        HStack(spacing: 15) {
                            Image(systemName: "person.circle.fill")
                                .resizable()
                                .frame(width: 70, height: 70)
                                .foregroundColor(.blue)
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text("Rashid Alshehhi")
                                    .font(.title3)
                                    .fontWeight(.bold)
                                
                                Text("Student Account")
                                    .font(.subheadline)
                                    .foregroundColor(.gray)
                            }
                            Spacer()
                        }
                        .padding()
                        .background(Color(UIColor.systemBackground))
                        .cornerRadius(15)
                        .shadow(color: Color.black.opacity(0.08), radius: 8, x: 0, y: 4)
                        .padding(.horizontal)
                        .padding(.top, 10)
                        
                        // MARK: - Settings & Options Block
                        VStack(spacing: 0) {
                            // Dark Mode Toggle
                            HStack(spacing: 15) {
                                Image(systemName: isDarkMode ? "moon.fill" : "sun.max.fill")
                                    .font(.title3)
                                    .foregroundColor(isDarkMode ? .purple : .orange)
                                    .frame(width: 30)
                                
                                Text("Dark Mode")
                                    .font(.subheadline)
                                    .fontWeight(.semibold)
                                
                                Spacer()
                                
                                Toggle("", isOn: $isDarkMode)
                                    .labelsHidden()
                            }
                            .padding(.vertical, 12)
                            .padding(.horizontal, 20)
                            
                            Divider().padding(.leading, 50)
                            
                            // Navigation to Rental History
                            NavigationLink(destination: RentalHistoryView()) {
                                ProfileRowItem(icon: "clock.fill", title: "Rental History")
                            }
                            .buttonStyle(PlainButtonStyle())
                            
                            Divider().padding(.leading, 50)
                            
                            ProfileRowItem(icon: "creditcard.fill", title: "Payment Methods")
                            Divider().padding(.leading, 50)
                            ProfileRowItem(icon: "questionmark.circle.fill", title: "Help & Support")
                        }
                        .background(Color(UIColor.systemBackground))
                        .cornerRadius(15)
                        .shadow(color: Color.black.opacity(0.08), radius: 8, x: 0, y: 4)
                        .padding(.horizontal)
                        
                        // MARK: - Log Out Button
                        Button(action: {
                            showLogoutAlert = true
                        }) {
                            Text("Log Out")
                                .font(.headline)
                                .foregroundColor(.red)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 16)
                                .background(Color(UIColor.systemBackground))
                                .cornerRadius(15)
                                .shadow(color: Color.black.opacity(0.08), radius: 8, x: 0, y: 4)
                        }
                        .padding(.horizontal)
                        .padding(.bottom, 20)
                        .alert("Log Out", isPresented: $showLogoutAlert) {
                            Button("Cancel", role: .cancel) { }
                            Button("Log Out", role: .destructive) {
                                isLoggedIn = false
                            }
                        } message: {
                            Text("Are you sure you want to log out of DriveEasy?")
                        }
                    }
                }
                
                // MARK: - Bottom Tab Bar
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
            .navigationTitle("Profile")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

struct ProfileRowItem: View {
    let icon: String
    let title: String
    
    var body: some View {
        HStack(spacing: 15) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundColor(.blue)
                .frame(width: 30)
            Text(title)
                .font(.subheadline)
                .fontWeight(.semibold)
                .foregroundColor(.primary)
            Spacer()
            Image(systemName: "chevron.right")
                .font(.footnote)
                .foregroundColor(.gray)
        }
        .padding(.vertical, 16)
        .padding(.horizontal, 20)
    }
}

#Preview {
    ProfileView(selectedTab: .constant(3))
}
