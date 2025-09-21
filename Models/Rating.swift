import Foundation

struct Rating: Identifiable {
    let id = UUID()
    let song: Song
    let stars: Int
    let timestamp: Date
    
    init(song: Song, stars: Int) {
        self.song = song
        self.stars = max(1, min(5, stars)) // Ensure stars are between 1-5
        self.timestamp = Date()
    }
}
