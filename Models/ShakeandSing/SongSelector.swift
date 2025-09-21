import Foundation
import SwiftUI
class SongSelector: ObservableObject {
    @Published var availableSongs: [Song]
    @Published var currentSong: Song? = nil
    @Published var isSelecting = false
    
    
    
    private var recentlyPlayedSongs: [Song]
    private let maxRecentSongs = 3
    
    init(songs: [Song]) {
        self.availableSongs = songs
        self.recentlyPlayedSongs = []
    }
    
    func selectRandomSong() {
        guard !availableSongs.isEmpty else {
            print("No songs available")
            return
        }
        
        isSelecting = true
        
        // Filter out recently played songs
        let eligibleSongs = availableSongs.filter { song in
            !recentlyPlayedSongs.contains { recent in
                recent.id == song.id
            }
        }
        
        // If all songs have been played recently, clear the history
        let songsToChooseFrom = eligibleSongs.isEmpty ? availableSongs : eligibleSongs
        
        // Randomly select a song
        if let selectedSong = songsToChooseFrom.randomElement() {
            currentSong = selectedSong
            addToRecentlyPlayed(selectedSong)
            print("Selected song: \(selectedSong.title) by \(selectedSong.artist)")
        }
        
        isSelecting = false
    }
    
    private func addToRecentlyPlayed(_ song: Song) {
        // Add the song to the beginning of the recent list
        recentlyPlayedSongs.insert(song, at: 0)
        
        // Keep only the most recent songs (remove oldest if over limit)
        if recentlyPlayedSongs.count > maxRecentSongs {
            recentlyPlayedSongs.removeLast()
        }
        
        // Clear recent history if we've played too many songs
        if recentlyPlayedSongs.count == availableSongs.count {
            let mostRecent = recentlyPlayedSongs[0]
            recentlyPlayedSongs = [mostRecent]
        }
    }
    
    func getSongStats() -> (total: Int, recent: Int, eligible: Int) {
        let eligibleCount = availableSongs.filter { song in
            !recentlyPlayedSongs.contains { recent in
                recent.id == song.id
            }
        }.count
        
        return (
            total: availableSongs.count,
            recent: recentlyPlayedSongs.count,
            eligible: eligibleCount
        )
    }
    
    func resetSelection() {
        currentSong = nil
        recentlyPlayedSongs.removeAll()
        isSelecting = false
        print("Song selection reset - all songs are now available")
    }
}
