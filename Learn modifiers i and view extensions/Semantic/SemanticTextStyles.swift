//
//  SemanticTextStyles.swift
//  Learn modifiers i and view extensions
//
//  Created by Steven Hertz on 10/19/25.
//

import SwiftUI

// MARK: - Semantic Text Styles

extension View {
    /// Styles text as an error message with red color.
    func errorText() -> some View {
        self.styledText(font: .callout, weight: .medium, color: .red)
    }
    
    /// Styles text as a success message with green color.
    func successText() -> some View {
        self.styledText(font: .callout, weight: .medium, color: .green)
    }
    
    /// Styles text as a warning message with orange color.
    func warningText() -> some View {
        self.styledText(font: .callout, weight: .medium, color: .orange)
    }
    
    /// Styles text as placeholder text with reduced opacity.
    func placeholderText() -> some View {
        self.styledText(font: .body, color: .secondary)
            .opacity(0.6)
    }
}

// MARK: - Preview

#Preview {
    VStack(alignment: .leading, spacing: 20) {
        Text("Error: Something went wrong")
            .errorText()
        
        Text("Success: Operation completed")
            .successText()
        
        Text("Warning: Check your input")
            .warningText()
        
        Text("Enter your email...")
            .placeholderText()
    }
    .padding()
}

