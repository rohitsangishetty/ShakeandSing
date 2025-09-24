# ShakeAndSing 🎤

A SwiftUI karaoke party game where players shake their device to get a random song, take turns performing, and rate each other’s performances.  
**Built solo using SwiftUI.**

---

## 📸 Screens & Demo

<p align="center">
  <img src="screenshots/setup.png" width="30%" />
  <img src="screenshots/gameplay.png" width="30%" />
  <img src="screenshots/ratings.png" width="30%" />
</p>

**Quick Walkthrough:**  
Open → Add players → Shake to get a random song → Perform → Rate & view results.

---

## ✨ Features

- Add and manage a list of players for a karaoke session.  
- Shake the device to randomly select a song from a curated database.  
- Track which players have performed and skip or reset turns.  
- Record performances with timestamps and calculate average scores.  
- Rate performances with a simple star-based system.  
- View recent performances and overall session statistics.  
- Display leaderboard and determine the winner.

---

## 🛠 Skills Demonstrated

- Designed and implemented **MVVM-style architecture** with SwiftUI.  
- Built custom **ObservableObject managers** for players, performances, and game flow.  
- Developed **interactive SwiftUI animations** for shake detection and song reveal.  
- Implemented **state management** with `@State`, `@StateObject`, and `@EnvironmentObject`.  
- Created **custom models** (`Player`, `Song`, `Performance`, `Rating`) with computed properties.  
- Added **sorting and filtering logic** for leaderboards and recent songs.  
- Built **reusable SwiftUI components** with adaptive styling.  
- Handled **randomized content selection** while avoiding recent repeats.  
- Integrated **dynamic session statistics** (averages, totals, best performance).  

---

## ⚙️ Tech Stack

- **Language:** Swift 5+  
- **Framework:** SwiftUI  
- **IDE:** Xcode 15+  
- **iOS Target:** iOS 17+  
- **Packages:** None (pure SwiftUI & Foundation)

---

## 🚀 Setup (Run in 2 Minutes)

1. Clone this repository:
   ```bash
   git clone https://github.com/username/ShakeAndSing.git
   cd ShakeAndSing
   ```
2. Open ShakeandSing.xcodeproj in Xcode 15+.
3. Select an iOS Simulator or a connected device.
4. Build & Run → Start shaking your phone to generate songs!

## 🔮 Future Improvements

- Persist player history and ratings using Core Data or CloudKit.  
- Add multiplayer support with Game Center or local networking.  
- Expand song library with categories, search, and favorites.  
- Include custom UI themes and dark mode refinements.

---

## 🙌 Credits & Inspiration

- Built using [CodeDreams](https://codedreams.app/).  
- Icons from SF Symbols.  
- Inspiration from classic karaoke party games.  

---

## 📄 License & Contact

**License:** MIT  

**Author:** Rohit Sangishetty
[LinkedIn](www.linkedin.com/in/rohit-sangishetty) · [Email](rsangishetty3@gatech.edu)
