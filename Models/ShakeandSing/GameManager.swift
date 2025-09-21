import Foundation
import SwiftUI

class GameManager: ObservableObject {
    @Published var players: [Player] = []
    @Published var currentPlayerIndex = 0
    @Published var completedPlayers: [UUID] = []
    @Published var isGameComplete = false
    
    var currentPlayer: Player? {
        guard !players.isEmpty && currentPlayerIndex < players.count else { return nil }
        return players[currentPlayerIndex]
    }
    
    var allPlayersCompleted: Bool {
        return completedPlayers.count == players.count && !players.isEmpty
    }
    
    init() {
        // Game starts with empty player list
    }
    
    func addPlayer(name: String) {
        let newPlayer = Player(name: name)
        players.append(newPlayer)
        print("Added player: \(name). Total players: \(players.count)")
    }
    
    func getPlayerCount() -> Int {
        return players.count
    }
    
    func resetGame() {
        players.removeAll()
        currentPlayerIndex = 0
        completedPlayers.removeAll()
        isGameComplete = false
        print("Game reset - ready for new players")
    }
    
    func nextTurn() {
        guard !players.isEmpty else { return }
        
        currentPlayerIndex = (currentPlayerIndex + 1) % players.count
        print("Next turn: \(currentPlayer?.name ?? "Unknown")")
    }
    
    func completeCurrentPlayerTurn(rating: Int) {
        guard let player = currentPlayer else { return }
        
        // Update player's rating
        if let index = players.firstIndex(where: { $0.id == player.id }) {
            players[index].rating = rating
        }
        
        // Mark player as completed
        completedPlayers.append(player.id)
        print("\(player.name) completed their turn with rating: \(rating)")
        
        // Check if game is complete
        checkGameCompletion()
        
        // Move to next player if game continues
        if !isGameComplete {
            nextTurn()
        }
    }
    
    private func checkGameCompletion() {
        if allPlayersCompleted {
            isGameComplete = true
            print("Game complete! All players have performed.")
        }
    }
    
    func getLeaderboard() -> [Player] {
        return players.sorted { player1, player2 in
            let rating1 = player1.rating ?? 0
            let rating2 = player2.rating ?? 0
            return rating1 > rating2
        }
    }
    
    func getAverageRating() -> Double {
        let ratingsSum = players.compactMap { $0.rating }.reduce(0, +)
        let ratedPlayersCount = players.compactMap { $0.rating }.count
        
        guard ratedPlayersCount > 0 else { return 0.0 }
        return Double(ratingsSum) / Double(ratedPlayersCount)
    }
    
    func getWinner() -> [Player] {
        let leaderboard = getLeaderboard()
        guard let topRating = leaderboard.first?.rating else { return [] }
        
        return leaderboard.filter { $0.rating == topRating }
    }
    
    func getGameSummary() -> (totalPlayers: Int, averageRating: Double, winner: String) {
        let winners = getWinner()
        let winnerName = winners.count == 1 ? winners.first?.name ?? "None" : "Tie!"
        
        return (
            totalPlayers: players.count,
            averageRating: getAverageRating(),
            winner: winnerName
        )
    }
}
