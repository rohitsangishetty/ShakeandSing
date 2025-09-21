import Foundation

enum SongGenre: String, CaseIterable {
    case rock = "Rock"
    case pop = "Pop"
    case country = "Country"
    case rb = "R&B"
    case classic = "Clasic"
    case disco = "Disco"
    case alternative = "Alternative"
    
    var displayName: String {
        return self.rawValue
    }
}

struct Song: Identifiable {
    let id = UUID()
    let title: String
    let artist: String
    let genre: SongGenre
    
    var genreDisplayName: String {
        return genre.displayName
    }
}

let sampleSongs = [
    Song(title: "Don't Stop Believin", artist: "Journey", genre: .rock),
    Song(title: "Shake It Off", artist: "Taylor Swift", genre: .pop),
    Song(title: "Bohemian Rhapsody", artist: "Queen", genre: .rock),
    Song(title: "I Want It That Way", artist: "Backstreet Boys", genre: .pop),
    Song(title: "Sweet Caroline", artist: "Neil Diamond", genre: .classic),
    Song(title: "Mr. Brightside", artist: "The Killers", genre: .alternative),
    Song(title: "Livin' on a Prayer", artist: "Bon Jovi", genre: .rock),
    Song(title: "Dancing Queen", artist: "ABBA", genre: .disco),
    Song(title: "Friends in Low Places", artist: "Garth Brooks", genre: .country),
    Song(title: "I Will Survive", artist: "Gloria Gaynor", genre: .disco),
    Song(title: "Piano Man", artist: "Billy Joel", genre: .classic),
    Song(title: "Wonderwall", artist: "Oasis", genre: .alternative),
    Song(title: "Love Story", artist: "Taylor Swift", genre: .pop),
    Song(title: "Don't Stop Me Now", artist: "Queen", genre: .rock),
    Song(title: "My Girl", artist: "The Temptations", genre: .rb),
    Song(title: "Sweet Home Alabama", artist: "Lynyrd Skynyrd", genre: .rock),
    Song(title: "I'm Yours", artist: "Jason Mraz", genre: .pop),
    Song(title: "Build Me Up Buttercup", artist: "The Foundations", genre: .classic),
    Song(title: "Hey Jude", artist: "The Beatles", genre: .classic),
    Song(title: "Crazy Little Thing Called Love", artist: "Queen", genre: .rock),
    Song(title: "Summer of '69", artist: "Bryan Adams", genre: .rock),
    Song(title: "I Want You Back", artist: "Jackson 5", genre: .rb),
    Song(title: "Brown Eyed Girl", artist: "Van Morrison", genre: .classic),
    Song(title: "Since U Been Gone", artist: "Kelly Clarkson", genre: .pop),
    Song(title: "Take Me Home, Country Roads", artist: "John Denver", genre: .country),
    Song(title: "Respect", artist: "Aretha Franklin", genre: .rb),
    Song(title: "Don't You (Forget About Me)", artist: "Simple Minds", genre: .alternative),
    Song(title: "Uptown Funk", artist: "Mark Ronson ft. Bruno Mars", genre: .pop),
    Song(title: "You're So Vain", artist: "Carly Simon", genre: .classic),
    Song(title: "Party in the U.S.A", artist: "Miley Cyrus", genre: .pop)
]

struct SongDatabase {
    static var totalSongs: Int {
        return sampleSongs.count
    }
    
    static var genreBreakdown: [SongGenre: Int] {
        var breakdown: [SongGenre: Int] = [:]
        for song in sampleSongs {
            breakdown[song.genre, default: 0] += 1
        }
        return breakdown
    }
    
    static var mostPopularGenre: SongGenre? {
        return genreBreakdown.max(by: { $0.value < $1.value })?.key
    }
    
    static func songs(in genre: SongGenre) -> [Song] {
        return sampleSongs.filter { $0.genre == genre}
    }
}
