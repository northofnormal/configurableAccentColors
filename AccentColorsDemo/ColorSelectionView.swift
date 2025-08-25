//
//  ColorSelectionView.swift
//  AccentColorsDemo
//
//  Created by Anne Cahalan on 8/24/25.
//

import SwiftUI

struct ColorSelectionView: View {
    @AppStorage("selectedAccentIndex") var selectedAccentIndex: Int = 0
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack {
            Text("Color Selection View")
                .foregroundStyle(.black)
                .font(.headline)

            ForEach(Color.accentColors, id: \.self) { color in
                Button {
                    selectedAccentIndex = Color.accentColors.firstIndex(of: color) ?? 0
                    dismiss()
                } label: {
                    RoundedRectangle(cornerRadius: 5)
                        .fill(color)
                        .frame(height: 28)
                }
            }
        }
        .listStyle(.inset)
        .scrollDisabled(true)
        .padding(.horizontal)
    }
}

#Preview {
    ColorSelectionView()
}
