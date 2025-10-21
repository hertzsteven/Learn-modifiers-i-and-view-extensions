//
//  HeadlineStyle.swift
//  Learn modifiers i and view extensions
//
//  Created by Steven Hertz on 10/19/25.
//

import SwiftUI

/// Preset for section headings (.headline + semibold) with color and alignment.
struct HeadlineStyle: ViewModifier {
    var color: Color
    var alignment: TextAlignment
    
    func body(content: Content) -> some View {
        content
            .font(.headline)
            .fontWeight(.semibold)
            .foregroundColor(color)
            .multilineTextAlignment(alignment)
    }
}

// MARK: - View Extension

extension View {
    /// Applies a semibold headline style with customizable color and alignment.
    /// - Parameters:
    ///   - color: The text color (default: `.primary`)
    ///   - alignment: The text alignment (default: `.leading`)
    func headlineStyle(
        color: Color = .primary,
        alignment: TextAlignment = .leading
    ) -> some View {
        modifier(HeadlineStyle(color: color, alignment: alignment))
    }
}

// MARK: - Preview

#Preview {
    VStack(alignment: .leading, spacing: 20) {
        Text("Section Headline")
            .headlineStyle()
        
        Text("Centered Headline")
            .headlineStyle(color: .purple, alignment: .center)
        
        Text("Green Headline")
            .headlineStyle(color: .green)
    }
    .padding()
}
