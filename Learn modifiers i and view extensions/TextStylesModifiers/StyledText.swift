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
