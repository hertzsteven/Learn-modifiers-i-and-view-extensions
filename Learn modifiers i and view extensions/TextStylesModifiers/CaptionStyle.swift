//
//  CaptionStyle.swift
//  Learn modifiers i and view extensions
//
//  Created by Steven Hertz on 10/19/25.
//

import SwiftUI

/// Preset for small, secondary text (.caption) with color and adjustable opacity.
struct CaptionStyle: ViewModifier {
    var color: Color
    var opacity: Double
    
    func body(content: Content) -> some View {
        content
            .font(.caption)
            .foregroundColor(color)
            .opacity(opacity)
    }
}

// MARK: - View Extension

extension View {
    /// Applies a caption style with customizable color and opacity for small, secondary text.
    /// - Parameters:
    ///   - color: The text color (default: `.secondary`)
    ///   - opacity: The opacity level (default: `1.0`)
    func captionStyle(
        color: Color = .secondary,
        opacity: Double = 1.0
    ) -> some View {
        modifier(CaptionStyle(color: color, opacity: opacity))
    }
}

// MARK: - Preview

#Preview {
    VStack(alignment: .leading, spacing: 20) {
        Text("Default caption text")
            .captionStyle()
        
        Text("Dimmed caption")
            .captionStyle(opacity: 0.6)
        
        Text("Gray caption")
            .captionStyle(color: .gray)
    }
    .padding()
}
