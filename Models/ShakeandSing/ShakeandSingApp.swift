//
//  ShakeandSingApp.swift
//  ShakeandSing
//
//  Created by Rohit  Sangishetty on 9/3/25.
//

import SwiftUI

@main
struct ShakeandSingApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(GameManager())
        }
    }
}
