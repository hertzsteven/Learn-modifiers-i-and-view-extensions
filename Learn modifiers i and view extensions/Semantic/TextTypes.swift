//
//  File.swift
//  Learn modifiers i and view extensions
//
//  Created by Steven Hertz on 10/19/25.
//

import SwiftUI

// MARK: - Semantic Text Styles (bonus suggestion)

extension View {
    /// For error messages
    func errorText() -> some View {
        self.styledText(font: .callout, weight: .medium, color: .red)
    }
    
    /// For success messages
    func successText() -> some View {
        self.styledText(font: .callout, weight: .medium, color: .green)
    }
    
    /// For warning messages
    func warningText() -> some View {
        self.styledText(font: .callout, weight: .medium, color: .orange)
    }
    
    /// For placeholder text
    func placeholderText() -> some View {
        self.styledText(font: .body, color: .secondary)
            .opacity(0.6)
    }
}
