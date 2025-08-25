//
//  ContentView.swift
//  AccentColorsDemo
//
//  Created by Anne Cahalan on 8/24/25.
//

import SwiftUI

struct ContentView: View {
    @Environment(\.customAccent) private var accentColor
    @State private var showColorSelectionView = false

    var body: some View {
        ZStack {
            Color.background

            VStack(spacing: 40) {
                Text("Some text in the selected accent color! Check out the button below:")
                    .font(.title)
                    .foregroundStyle(accentColor)
                    .multilineTextAlignment(.center)

                Button("Switch Accent Color") {
                    showColorSelectionView = true
                }
                .buttonStyle(.borderedProminent)
                .tint(accentColor)
            }
            .padding()
        }
        .sheet(isPresented: $showColorSelectionView) {
            ColorSelectionView()
                .presentationDetents([.height(200)])
        }

    }
}

#Preview {
    ContentView()
}
