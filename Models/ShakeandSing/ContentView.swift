import SwiftUI
import CoreMotion


struct ContentView: View {
    @State private var shakeDetected = false
    @State private var shakeCount = 0
    @State private var currentSong: Song? = nil
    @State private var showSongAnimation = false
    @State private var songOpacity: Double = 0
    @State private var songScale: Double = 0.5
    @State private var songOffset: CGFloat = 50
    @State private var emojiRotation: Double = 0
    @State private var showingRating = false
    @State private var currentRating = 0
    @State private var savedRatings: [Rating] = []
    @State private var showingRatingsHistory = false
    @StateObject private var performanceManager = PerformanceManager()
    @EnvironmentObject var gameManager: GameManager
    

    
    
    
    var body: some View {
        PlayerSetupView()
        VStack(spacing: 30) {
            if let song = currentSong {
                // Display selected song with animations
                VStack(spacing: 15) {
                    Text("🎵 Your Song:")
                        .font(.title2)
                        .foregroundColor(.gray)
                        .opacity(songOpacity)
                        .offset(y: songOffset * 0.5)
                    
                    Text(song.title)
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.primary)
                        .multilineTextAlignment(.center)
                        .opacity(songOpacity)
                        .scaleEffect(songScale)
                        .offset(y: songOffset)
                    
                    Text("by \(song.artist)")
                        .font(.title)
                        .foregroundColor(.secondary)
                        .opacity(songOpacity * 0.9)
                        .offset(y: songOffset * 0.8)
                    
                    Text(song.genre.displayName)
                        .font(.headline)
                        .foregroundColor(.gray)
                        .padding(.horizontal)
                        .padding(.vertical, 5)
                        .background(Color.gray.opacity(0.2))
                        .cornerRadius(15)
                        .opacity(songOpacity * 0.8)
                        .scaleEffect(songScale * 0.95)
                        .offset(y: songOffset * 0.6)
                    
                    Button("Select New Song") {
                        resetSongSelection()
                    }
                    .font(.title2)
                    .foregroundColor(.white)
                    .padding()
                    .background(Color.blue)
                    .cornerRadius(10)
                    .padding(.top)
                    .opacity(songOpacity)
                    .scaleEffect(songScale * 0.9)
                    
                    Button("Record Performance") {
                        let performanceId = performanceManager.addPerformance(song: song, performerName: "Karaoke Singer")
                        print("Recorded performance with ID: \(performanceId)")
                    }
                    .font(.title2)
                    .foregroundColor(.white)
                    .padding()
                    .background(Color.green)
                    .cornerRadius(10)
                    
                    Button("Rate Performance") {
                        currentRating = 0
                        showingRating = true
                    }
                    .font(.title2)
                    .foregroundColor(.white)
                    .padding()
                    .background(Color.orange)
                    .cornerRadius(10)
                    
                    Text("🎵")
                        .font(.system(size: 50))
                        .rotationEffect(.degrees(emojiRotation))
                        .opacity(songOpacity)
                        .scaleEffect(songScale)
                        .onAppear {
                            withAnimation(
                                .easeInOut(duration: 0.8)
                                .repeatCount(3, autoreverses: true)
                                .delay(0.8)
                            ) {
                                emojiRotation = 360
                            }
                        }
                }
            } else {
                // Initial state - no song selected
                Text(shakeDetected ? "Selecting Song..." : "Shake to Generate Song!")
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundColor(shakeDetected ? .white : .blue)
                    .multilineTextAlignment(.center)
                    .padding()
                
                Text(shakeDetected ? "🎵" : "📱")
                    .font(.system(size: 60))
            }
            
            Text("Shakes: \(shakeCount)")
                .font(.title2)
                .fontWeight(.semibold)
                .foregroundColor(.gray)
            
            Button("View Ratings (\(savedRatings.count))") {
                showingRatingsHistory = true
            }
            .font(.headline)
            .foregroundColor(.blue)
            .padding()
            .background(Color.blue.opacity(0.1))
            .cornerRadius(8)
            
            Button("Select New Song") {
                currentSong = nil
            }
            .font(.title2)
            .foregroundColor(.white)
            .padding()
            .background(Color.blue)
            .cornerRadius(10)
            .padding(.top)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(
            shakeDetected ? Color.green.opacity(0.8) :
            currentSong != nil ? Color.purple.opacity(0.1) :
            Color.blue.opacity(0.1)
        )
        .animation(.easeInOut(duration: 1.0), value: currentSong?.title)
        .animation(.easeInOut(duration: 0.3), value: shakeDetected)
        .onReceive(NotificationCenter.default.publisher(for: UIDevice.deviceDidShakeNotification)) { _ in
            shakeCount += 1
            selectRandomSong()
            
            withAnimation(.easeInOut(duration: 0.3)) {
                shakeDetected = true
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                withAnimation(.easeInOut(duration: 0.3)) {
                    shakeDetected = false
                }
            }
        }
        
        .sheet(isPresented: $showingRating) {
            if let song = currentSong {
                VStack(spacing: 30) {
                    Text("Rate the Performance")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    VStack(spacing: 15) {
                        Text(song.title)
                            .font(.title)
                            .fontWeight(.semibold)
                            .multilineTextAlignment(.center)
                        
                        Text("by \(song.artist)")
                            .font(.headline)
                            .foregroundColor(.gray)
                    }
                    
                    starRatingView
                    
                    HStack(spacing: 20) {
                        Button("Cancel") {
                            showingRating = false
                            currentRating = 0
                        }
                        .font(.title2)
                        .foregroundColor(.gray)
                        .padding()
                        .background(Color.gray.opacity(0.2))
                        .cornerRadius(10)
                        
                        Button("Save Rating") {
                            if currentRating > 0, let song = currentSong {
                                let newRating = Rating(song: song, stars: currentRating)
                                savedRatings.append(newRating)
                                showingRating = false
                                currentRating = 0
                            }
                        }
                        .font(.title2)
                        .foregroundColor(.white)
                        .padding()
                        .background(currentRating > 0 ? Color.green : Color.gray)
                        .cornerRadius(10)
                        .disabled(currentRating == 0)
                    }
                }
                .padding()
            }
        }
        
        .sheet(isPresented: $showingRatingsHistory) {
            NavigationView {
                ratingsHistoryView
                    .navigationTitle("Ratings History")
                    .navigationBarTitleDisplayMode(.inline)
                    .toolbar {
                        ToolbarItem(placement: .navigationBarTrailing) {
                            Button("Done") {
                                showingRatingsHistory = false
                            }
                        }
                    }
            }
        }
    }
    
    private func selectRandomSong() {
        // Reset animation states
        showSongAnimation = false
        songOpacity = 0
        songScale = 0.5
        songOffset = 50
        
    
        
        // Select random song
        currentSong = sampleSongs.randomElement()
        print("Selected song: \(currentSong?.title ?? "None")")
        
        // Trigger animations with slight delays
        withAnimation(.easeOut(duration: 0.6)) {
            showSongAnimation = true
            songOpacity = 1.0
        }
        
        withAnimation(.spring(response: 0.8, dampingFraction: 0.6).delay(0.2)) {
            songScale = 1.0
        }
        
        withAnimation(.easeOut(duration: 0.5).delay(0.1)) {
            songOffset = 0
        }
    }
    
    private var starRatingView: some View {
        HStack(spacing: 8) {
            ForEach(1...5, id: \.self) { star in
                Button(action: {
                    currentRating = star
                }) {
                    Image(systemName: star <= currentRating ? "star.fill" : "star")
                        .font(.title)
                        .foregroundColor(star <= currentRating ? .yellow : .gray)
                }
            }
        }
    }
    
    private var ratingsHistoryView: some View {
        ScrollView {
            LazyVStack(alignment: .leading, spacing: 15) {
                Text("Session Ratings")
                    .font(.title2)
                    .fontWeight(.bold)
                    .padding(.horizontal)
                
                if savedRatings.isEmpty {
                    Text("No ratings yet! Rate some performances to see them here.")
                        .font(.body)
                        .foregroundColor(.gray)
                        .multilineTextAlignment(.center)
                        .padding()
                } else {
                    ForEach(savedRatings.reversed()) { rating in
                        VStack(alignment: .leading, spacing: 8) {
                            Text(rating.song.title)
                                .font(.headline)
                                .fontWeight(.semibold)
                            
                            Text("by \(rating.song.artist)")
                                .font(.subheadline)
                                .foregroundColor(.gray)
                            
                            HStack {
                                ForEach(1...5, id: \.self) { star in
                                    Image(systemName: star <= rating.stars ? "star.fill" : "star")
                                        .font(.caption)
                                        .foregroundColor(star <= rating.stars ? .yellow : .gray)
                                }
                                
                                Text("(\(rating.stars)/5)")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                        }
                        .padding()
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(10)
                        .padding(.horizontal)
                    }
                }
            }
        }
    }
    
    private func resetSongSelection() {
        withAnimation(.easeIn(duration: 0.4)) {
            songOpacity = 0
            songScale = 0.8
            songOffset = -30
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
            currentSong = nil
            showSongAnimation = false
        }
    }
}
struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}

extension UIDevice {
    static let deviceDidShakeNotification = Notification.Name(rawValue: "deviceDidShakeNotification")
}

extension UIWindow {
    open override func motionEnded(_ motion: UIEvent.EventSubtype, with event: UIEvent?) {
        if motion == .motionShake {
            NotificationCenter.default.post(name: UIDevice.deviceDidShakeNotification, object: nil)
        }
    }
}
