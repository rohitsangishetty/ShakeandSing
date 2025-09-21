import Foundation

struct Player: Identifiable {
    let id = UUID()
    var name: String
    var hasPerformed: Bool = false
    var rating: Int? // 1-5 stars, nil until rated
    
    init(name: String) {
        self.name = name
        self.hasPerformed = false
        self.rating = nil
    }
}
