//
//  TitleStyle.swift
//  Learn modifiers i and view extensions
//
//  Created by Steven Hertz on 10/19/25.
//

import SwiftUI

/// Preset for prominent titles (.title + bold) with color and alignment.
struct TitleStyle: ViewModifier {
    var color: Color
    var alignment: TextAlignment
    
    func body(content: Content) -> some View {
        content
            .font(.title)
            .fontWeight(.bold)
            .foregroundColor(color)
            .multilineTextAlignment(alignment)
    }
}

// MARK: - View Extension

extension View {
    /// Applies a bold title style with customizable color and alignment.
    /// - Parameters:
    ///   - color: The text color (default: `.primary`)
    ///   - alignment: The text alignment (default: `.leading`)
    func titleStyle(
        color: Color = .primary,
        alignment: TextAlignment = .leading
    ) -> some View {
        modifier(TitleStyle(color: color, alignment: alignment))
    }
}

// MARK: - Preview

#Preview {
    VStack(alignment: .leading, spacing: 20) {
        Text("Default Title")
            .titleStyle()
        
        Text("Centered Blue Title")
            .titleStyle(color: .blue, alignment: .center)
        
        Text("Red Title")
            .titleStyle(color: .red)
    }
    .padding()
}
