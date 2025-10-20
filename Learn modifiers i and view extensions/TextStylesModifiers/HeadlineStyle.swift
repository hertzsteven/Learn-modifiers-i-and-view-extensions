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
