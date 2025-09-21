import SwiftUI

struct KaraokeGameView: View {
    @ObservedObject var playerManager: PlayerManager
    @State private var shakeDetected = false
    @State private var currentSong: Song?
    @State private var currentPlayerIndex = 0
    @Environment(\.dismiss) private var dismiss
    
    var currentPlayer: Player? {
        guard !playerManager.players.isEmpty && currentPlayerIndex < playerManager.players.count else {
            return nil
        }
        return playerManager.players[currentPlayerIndex]
    }
    
    var body: some View {
        VStack(spacing: 20) {
            // Header with back button
            HStack {
                Button("← Back to Setup") {
                    dismiss()
                }
                .font(.headline)
                .foregroundColor(.blue)
                
                Spacer()
                
                let stats = playerManager.getPlayerStats()
                Text("\(stats.performed)/\(stats.total) performed")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            .padding(.horizontal)
            
            // Current player section
            if let player = currentPlayer {
                VStack(spacing: 10) {
                    Text("Current Player:")
                        .font(.headline)
                        .foregroundColor(.gray)
                    
                    Text(player.name)
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.blue)
                    
                    if player.hasPerformed {
                        Text("✓ Already performed this round")
                            .foregroundColor(.green)
                            .font(.subheadline)
                    }
                }
                .padding()
                .background(Color.blue.opacity(0.1))
                .cornerRadius(15)
                .padding(.horizontal)
            }
            
            // Song selection area
            VStack(spacing: 20) {
                if let song = currentSong {
                    VStack(spacing: 15) {
                        Text("🎵 Your Song:")
                            .font(.title2)
                            .foregroundColor(.gray)
                        
                        Text(song.title)
                            .font(.title)
                            .fontWeight(.bold)
                            .multilineTextAlignment(.center)
                        
                        Text("by \(song.artist)")
                            .font(.headline)
                            .foregroundColor(.secondary)
                        
                        Text(song.genre.displayName)
                            .font(.subheadline)
                            .foregroundColor(.gray)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 4)
                            .background(Color.gray.opacity(0.2))
                            .cornerRadius(8)
                    }
                } else {
                    VStack(spacing: 15) {
                        Text(shakeDetected ? "🎵" : "📱")
                            .font(.system(size: 80))
                        
                        Text(shakeDetected ? "Selecting song..." : "Shake for a song!")
                            .font(.title)
                            .fontWeight(.semibold)
                            .foregroundColor(shakeDetected ? .green : .blue)
                            .multilineTextAlignment(.center)
                    }
                }
            }
            .frame(maxWidth: .infinity)
            .frame(minHeight: 200)
            .background(shakeDetected ? Color.green.opacity(0.2) : Color.gray.opacity(0.1))
            .cornerRadius(20)
            .padding(.horizontal)
            
            Spacer()
            
            // Game controls
            VStack(spacing: 15) {
                if currentSong != nil {
                    HStack(spacing: 20) {
                        Button("Mark as Performed") {
                            if let player = currentPlayer {
                                playerManager.markPlayerAsPerformed(player)
                                nextPlayer()
                            }
                        }
                        .font(.headline)
                        .foregroundColor(.white)
                        .padding()
                        .background(Color.green)
                        .cornerRadius(10)
                        
                        Button("Skip Player") {
                            nextPlayer()
                        }
                        .font(.headline)
                        .foregroundColor(.white)
                        .padding()
                        .background(Color.orange)
                        .cornerRadius(10)
                    }
                    
                    Button("New Song") {
                        currentSong = nil
                    }
                    .font(.subheadline)
                    .foregroundColor(.blue)
                }
                
                Button("Reset All Performances") {
                    playerManager.resetAllPerformances()
                    currentPlayerIndex = 0
                }
                .font(.subheadline)
                .foregroundColor(.red)
            }
            .padding(.horizontal)
            .padding(.bottom)
        }
        .onReceive(NotificationCenter.default.publisher(for: UIDevice.deviceDidShakeNotification)) { _ in
            guard currentSong == nil else { return }
            
            selectRandomSong()
            
            withAnimation(.easeInOut(duration: 0.5)) {
                shakeDetected = true
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                withAnimation(.easeInOut(duration: 0.3)) {
                    shakeDetected = false
                }
            }
        }
    }
    
    private func selectRandomSong() {
        currentSong = sampleSongs.randomElement()
    }
    
    private func nextPlayer() {
        currentSong = nil
        currentPlayerIndex = (currentPlayerIndex + 1) % playerManager.players.count
    }
}
