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
