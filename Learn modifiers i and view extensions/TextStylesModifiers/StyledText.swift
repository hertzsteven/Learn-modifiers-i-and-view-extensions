//
//  StyledText.swift
//  Learn modifiers i and view extensions
//
//  Created by Steven Hertz on 10/19/25.
//

import SwiftUI

/// A configurable text style that centralizes common text modifiers (font, weight, color, alignment, line limit, spacing).
struct StyledText: ViewModifier {
    var font: Font
    var weight: Font.Weight
    var color: Color
    var alignment: TextAlignment
    var lineLimit: Int?
    var lineSpacing: CGFloat?
    
    func body(content: Content) -> some View {
        content
            .font(font)
            .fontWeight(weight)
            .foregroundColor(color)
            .multilineTextAlignment(alignment)
            .lineLimit(lineLimit)
            .ifLet(lineSpacing) { view, spacing in
                view.lineSpacing(spacing)
            }
    }
}

// MARK: - View Extension

extension View {
    /// Applies a customizable text style with font, weight, color, alignment, line limit, and line spacing.
    /// - Parameters:
    ///   - font: The font to apply (default: `.body`)
    ///   - weight: The font weight (default: `.regular`)
    ///   - color: The text color (default: `.primary`)
    ///   - alignment: The text alignment (default: `.leading`)
    ///   - lineLimit: Optional maximum number of lines
    ///   - lineSpacing: Optional spacing between lines
    func styledText(
        font: Font = .body,
        weight: Font.Weight = .regular,
        color: Color = .primary,
        alignment: TextAlignment = .leading,
        lineLimit: Int? = nil,
        lineSpacing: CGFloat? = nil
    ) -> some View {
        modifier(StyledText(
            font: font,
            weight: weight,
            color: color,
            alignment: alignment,
            lineLimit: lineLimit,
            lineSpacing: lineSpacing
        ))
    }
}

// MARK: - Preview

#Preview {
    VStack(spacing: 20) {
        Text("Default styled text")
            .styledText()
        
        Text("Custom font and color")
            .styledText(font: .title2, weight: .bold, color: .blue)
        
        Text("Multi-line text with custom spacing and limit")
            .styledText(lineLimit: 2, lineSpacing: 8)
    }
    .padding()
}
