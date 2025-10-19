//
//  EmphasizedText.swift
//  Learn modifiers i and view extensions
//
//  Created by Steven Hertz on 10/19/25.
//

import SwiftUI
/// Emphasizes short text with semibold weight and a pill-like background.
struct EmphasizedText: ViewModifier {
    var color: Color
    var backgroundColor: Color
    
    func body(content: Content) -> some View {
        content
            .fontWeight(.semibold)
            .foregroundColor(color)
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(backgroundColor)
            .cornerRadius(6)
    }
}
