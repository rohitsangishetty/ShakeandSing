import Foundation
import SwiftUI

class PlayerManager: ObservableObject {
    @Published var players: [Player] = []
    @Published var currentPlayer: Player?
    
    func addPlayer(name: String) {
        guard !name.isEmpty else { return }
        let newPlayer = Player(name: name)
        players.append(newPlayer)
        print("Added player: \(name)")
    }
    
    func markPlayerAsPerformed(_ player: Player) {
        if let index = players.firstIndex(where: { $0.id == player.id }) {
            players[index].hasPerformed = true
        }
    }
    
    func resetAllPerformances() {
        for index in players.indices {
            players[index].hasPerformed = false
        }
        print("Reset all player performances")
    }
    
    func getPlayerStats() -> (total: Int, performed: Int, remaining: Int) {
        let performedCount = players.filter { $0.hasPerformed }.count
        return (
            total: players.count,
            performed: performedCount,
            remaining: players.count - performedCount
        )
    }
    
    func removePlayer(_ player: Player) {
        players.removeAll { $0.id == player.id }
    }
}
