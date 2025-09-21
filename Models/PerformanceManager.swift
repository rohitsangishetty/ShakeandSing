import Foundation
import SwiftUI

class PerformanceManager: ObservableObject {
    @Published var performances: [Performance] = []
    
    init() {
        // Initialize with empty performance history
    }
    
    // Methods for managing performances will go here
    func addPerformance(song: Song, performerName: String) -> UUID {
        let newPerformance = Performance(song: song, performerName: performerName)
        performances.append(newPerformance)
        print("Added performance: \(performerName) singing \(song.title)")
        return newPerformance.id
    }
    
    func addRating(to performanceId: UUID, rating: Int) {
        guard rating >= 1 && rating <= 10 else {
            print("Rating must be between 1 and 10")
            return
        }
        
        if let index = performances.firstIndex(where: { $0.id == performanceId }) {
            performances[index].ratings.append(rating)
            let avgScore = performances[index].averageScore
            print("Added rating \(rating). New average: \(String(format: "%.1f", avgScore))")
        } else {
            print("Performance not found")
        }
    }
    
    func getSessionStatistics() -> (bestPerformance: Performance?, overallAverage: Double, totalPerformances: Int, totalRatings: Int) {
        guard !performances.isEmpty else {
            return (nil, 0.0, 0, 0)
        }
        
        let bestPerformance = performances.max { $0.averageScore < $1.averageScore }
        
        let totalRatings = performances.reduce(0) { $0 + $1.ratings.count }
        let totalPoints = performances.reduce(0.0) { result, performance in
            result + (performance.averageScore * Double(performance.ratings.count))
        }
        
        let overallAverage = totalRatings > 0 ? totalPoints / Double(totalRatings) : 0.0
        
        return (
            bestPerformance: bestPerformance,
            overallAverage: overallAverage,
            totalPerformances: performances.count,
            totalRatings: totalRatings
        )
    }
    
    func getRecentPerformances(limit: Int = 5) -> [Performance] {
        return performances
            .sorted { $0.timestamp > $1.timestamp }
            .prefix(limit)
            .map { $0 }
    }
}
