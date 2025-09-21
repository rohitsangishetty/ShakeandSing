import SwiftUI

struct PlayerSetupView: View {
    @StateObject private var playerManager = PlayerManager()
    @State private var newPlayerName = ""
    @State private var showKaraokeView = false
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                Text("Setup Players")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .padding(.top)
                
                // Add player section
                HStack {
                    TextField("Enter player name", text: $newPlayerName)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                    
                    Button("Add") {
                        playerManager.addPlayer(name: newPlayerName.trimmingCharacters(in: .whitespacesAndNewlines))
                        newPlayerName = ""
                    }
                    .disabled(newPlayerName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(newPlayerName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? Color.gray : Color.blue)
                    .cornerRadius(8)
                }
                .padding(.horizontal)
                
                // Player list
                if playerManager.players.isEmpty {
                    Text("No players added yet")
                        .foregroundColor(.gray)
                        .padding()
                } else {
                    List {
                        ForEach(playerManager.players) { player in
                            HStack {
                                Text(player.name)
                                    .font(.headline)
                                Spacer()
                                if player.hasPerformed {
                                    Text("✓ Performed")
                                        .foregroundColor(.green)
                                        .font(.caption)
                                }
                            }
                        }
                        .onDelete(perform: deletePlayer)
                    }
                }
                
                // Statistics
                let stats = playerManager.getPlayerStats()
                Text("Total Players: \(stats.total)")
                    .font(.headline)
                    .foregroundColor(.gray)
                
                Spacer()
                
                // Start karaoke button
                if !playerManager.players.isEmpty {
                    Button("Start Karaoke! 🎵") {
                        showKaraokeView = true
                    }
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.green)
                    .cornerRadius(12)
                    .padding(.horizontal)
                }
            }
            .navigationTitle("ShakeAndSing")
            .navigationBarTitleDisplayMode(.inline)
        }
        .fullScreenCover(isPresented: $showKaraokeView) {
            KaraokeGameView(playerManager: playerManager)
        }
    }
    
    private func deletePlayer(at offsets: IndexSet) {
        for index in offsets {
            playerManager.removePlayer(playerManager.players[index])
        }
    }
}
