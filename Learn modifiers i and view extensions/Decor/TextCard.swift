//
//  TextCard.swift
//  Learn modifiers i and view extensions
//
//  Created by Steven Hertz on 10/19/25.
//

import SwiftUI

/// Wraps text in a padded, rounded rectangle card with optional shadow.
struct TextCard: ViewModifier {
    var backgroundColor: Color
    var cornerRadius: CGFloat
    var shadowRadius: CGFloat
    var padding: EdgeInsets
    
    func body(content: Content) -> some View {
        content
            .padding(padding)
            .background(backgroundColor)
            .cornerRadius(cornerRadius)
            .shadow(radius: shadowRadius)
    }
}

// MARK: - View Extension

extension View {
    /// Wraps content in a card with customizable background, corner radius, shadow, and padding.
    /// - Parameters:
    ///   - backgroundColor: The card's background color (default: `.systemGray6`)
    ///   - cornerRadius: The corner radius of the card (default: `10`)
    ///   - shadowRadius: The shadow radius (default: `0`)
    ///   - padding: The internal padding (default: 12 top/bottom, 16 leading/trailing)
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
}

// MARK: - Preview

#Preview {
    VStack(spacing: 20) {
        Text("Default card")
            .textCard()
        
        Text("Card with shadow")
            .textCard(shadowRadius: 5)
        
        Text("Custom colored card")
            .textCard(
                backgroundColor: .blue.opacity(0.1),
                cornerRadius: 15,
                shadowRadius: 3
            )
        
        Text("Large padding card")
            .textCard(
                padding: EdgeInsets(top: 20, leading: 30, bottom: 20, trailing: 30)
            )
    }
    .padding()
}
