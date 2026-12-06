import SwiftUI

struct CarConnectionView: View {
    @State private var isConnected = false
    @State private var isUnlocked = false
    @State private var pulse = false
    
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack(spacing: 40) {
            
            // MARK: - Header
            HStack {
                Button(action: { dismiss() }) {
                    Image(systemName: "chevron.left")
                        .font(.title2)
                        .foregroundColor(.primary)
                }
                Spacer()
                Text("Digital Key")
                    .font(.title2)
                    .fontWeight(.bold)
                Spacer()
                Image(systemName: "chevron.left").opacity(0)
            }
            .padding(.horizontal)
            .padding(.top, 10)
            
            Spacer()
            
            // MARK: - Pulsing Connection Animation
            ZStack {
                Circle()
                    .stroke(isConnected ? Color.green.opacity(0.3) : Color.blue.opacity(0.3), lineWidth: 40)
                    .scaleEffect(pulse ? 1.2 : 0.8)
                    .animation(.easeInOut(duration: 1.5).repeatForever(autoreverses: true), value: pulse)
                
                Circle()
                    .fill(isConnected ? Color.green : Color.blue)
                    .frame(width: 150, height: 150)
                    .shadow(color: isConnected ? .green.opacity(0.4) : .blue.opacity(0.4), radius: 20, x: 0, y: 10)
                
                Image(systemName: isUnlocked ? "lock.open.fill" : (isConnected ? "car.fill" : "wave.3.forward.circle.fill"))
                    .font(.system(size: 60))
                    .foregroundColor(.white)
            }
            .onAppear {
                pulse = true
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
                    withAnimation {
                        isConnected = true
                    }
                }
            }
            
            // MARK: - Status Text
            VStack(spacing: 12) {
                Text(isUnlocked ? "Vehicle Unlocked" : (isConnected ? "Connected to Vehicle" : "Searching for Vehicle..."))
                    .font(.title2)
                    .fontWeight(.bold)
                
                Text(isUnlocked ? "You can now open the doors and start the engine." : (isConnected ? "Secure Bluetooth connection established. Tap below to unlock." : "Hold your phone near the driver's door handle to connect."))
                    .font(.subheadline)
                    .foregroundColor(.gray)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)
            }
            
            Spacer()
            
            // MARK: - Lock / Unlock Button
            Button(action: {
                if isConnected {
                    withAnimation(.spring()) {
                        isUnlocked.toggle()
                    }
                }
            }) {
                HStack {
                    Image(systemName: isUnlocked ? "lock.fill" : "lock.open.fill")
                    Text(isUnlocked ? "Lock Vehicle" : "Unlock Vehicle")
                }
                .font(.headline)
                .fontWeight(.bold)
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(isConnected ? (isUnlocked ? Color.red : Color.blue) : Color.gray.opacity(0.5))
                .cornerRadius(15)
                .shadow(color: isConnected ? (isUnlocked ? Color.red.opacity(0.3) : Color.blue.opacity(0.3)) : Color.clear, radius: 8, x: 0, y: 4)
            }
            .disabled(!isConnected)
            .padding(.horizontal, 30)
            .padding(.bottom, 40)
        }
        .navigationBarHidden(true)
    }
}

#Preview {
    CarConnectionView()
}
