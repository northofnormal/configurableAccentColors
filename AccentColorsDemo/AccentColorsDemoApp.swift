//
//  AccentColorsDemoApp.swift
//  AccentColorsDemo
//
//  Created by Anne Cahalan on 8/24/25.
//

import SwiftUI

@main
struct AccentColorsDemoApp: App {
    @AppStorage("selectedAccentIndex") var selectedAccentIndex = 0

    var body: some Scene {
        WindowGroup {
            ContentView()
                .background(Color.background)
                .environment(
                    \.customAccent,
                     .accentColors[selectedAccentIndex]
                )
        }
    }
}
