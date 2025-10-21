//
//  EmphasizedText.swift
//  Learn modifiers i and view extensions
//
//  Created by Steven Hertz on 10/19/25.
//

import SwiftUI

/// Emphasizes short text with semibold weight and a pill-like background.
struct EmphasizedText: ViewModifier {
    var color: Color
    var backgroundColor: Color
    
    func body(content: Content) -> some View {
        content
            .fontWeight(.semibold)
            .foregroundColor(color)
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(backgroundColor)
            .cornerRadius(6)
    }
}

// MARK: - View Extension

extension View {
    /// Emphasizes text with a pill-shaped background, ideal for badges or inline highlights.
    /// - Parameters:
    ///   - color: The text color (default: `.white`)
    ///   - backgroundColor: The background color (default: `.blue`)
    func emphasized(
        color: Color = .white,
        backgroundColor: Color = .blue
    ) -> some View {
        modifier(EmphasizedText(color: color, backgroundColor: backgroundColor))
    }
}

// MARK: - Preview

#Preview {
    VStack(spacing: 20) {
        Text("NEW")
            .emphasized()
        
        Text("SALE")
            .emphasized(backgroundColor: .red)
        
        Text("Featured")
            .emphasized(backgroundColor: .purple)
        
        Text("Beta")
            .emphasized(color: .black, backgroundColor: .yellow)
    }
    .padding()
}
