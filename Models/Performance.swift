import Foundation

struct Performance: Identifiable {
    let id = UUID()
    let song: Song
    let performerName: String
    var ratings: [Int] = [] // Array of ratings from 1-10
    var averageScore: Double {
        guard !ratings.isEmpty else { return 0.0 }
        let sum = ratings.reduce(0, +)
        return Double(sum) / Double(ratings.count)
    }
    let timestamp: Date
    
    init(song: Song, performerName: String) {
        self.song = song
        self.performerName = performerName
        self.timestamp = Date()
    }
}
