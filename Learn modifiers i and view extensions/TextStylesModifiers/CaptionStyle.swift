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
