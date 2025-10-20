//
//  ViewExtensions.swift
//  Learn modifiers i and view extensions
//
//  Created by Steven Hertz on 10/19/25.
//

import SwiftUI

// MARK: - View Extensions

extension View {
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
    
    func titleStyle(
        color: Color = .primary,
        alignment: TextAlignment = .leading
    ) -> some View {
        modifier(TitleStyle(color: color, alignment: alignment))
    }
    
    func headlineStyle(
        color: Color = .primary,
        alignment: TextAlignment = .leading
    ) -> some View {
        modifier(HeadlineStyle(color: color, alignment: alignment))
    }
    
    func captionStyle(
        color: Color = .secondary,
        opacity: Double = 1.0
    ) -> some View {
        modifier(CaptionStyle(color: color, opacity: opacity))
    }
    
    func textCard(
        backgroundColor: Color = Color(.systemGray6),
        cornerRadius: CGFloat = 10,
        shadowRadius: CGFloat = 0,
        padding: EdgeInsets = EdgeInsets(top: 12, leading: 16, bottom: 12, trailing: 16)
    ) -> some View {
        modifier(TextCard(
            backgroundColor: backgroundColor,
            cornerRadius: cornerRadius,
            shadowRadius: shadowRadius,
            padding: padding
        ))
    }
    
    func emphasized(
        color: Color = .white,
        backgroundColor: Color = .blue
    ) -> some View {
        modifier(EmphasizedText(color: color, backgroundColor: backgroundColor))
    }
    
    func truncated(
        lineLimit: Int = 1,
        reservesSpace: Bool = false
    ) -> some View {
        modifier(TruncatedText(lineLimit: lineLimit, reservesSpace: reservesSpace))
    }
    
    // Helper for conditional modifiers
    @ViewBuilder
    func apply<V: View>(@ViewBuilder _ transform: (Self) -> V) -> some View {
        transform(self)
    }
}