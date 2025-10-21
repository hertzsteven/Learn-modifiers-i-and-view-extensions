//
//  TruncatedText.swift
//  Learn modifiers i and view extensions
//
//  Created by Steven Hertz on 10/19/25.
//

import SwiftUI

/// Truncates text to a set number of lines with tail ellipsis; can reserve layout space.
struct TruncatedText: ViewModifier {
    var lineLimit: Int
    var reservesSpace: Bool
    
    func body(content: Content) -> some View {
        content
            .lineLimit(lineLimit)
            .truncationMode(.tail)
            .if(reservesSpace) { view in
                view.fixedSize(horizontal: false, vertical: true)
            }
    }
}

// MARK: - View Extension

extension View {
    /// Truncates text to a specified number of lines with an ellipsis.
    /// - Parameters:
    ///   - lineLimit: Maximum number of lines before truncation (default: `1`)
    ///   - reservesSpace: Whether to reserve layout space (default: `false`)
    func truncated(
        lineLimit: Int = 1,
        reservesSpace: Bool = false
    ) -> some View {
        modifier(TruncatedText(lineLimit: lineLimit, reservesSpace: reservesSpace))
    }
}

// MARK: - Preview

#Preview {
    VStack(spacing: 20) {
        Text("This is a very long text that will be truncated at one line with an ellipsis at the end")
            .truncated()
        
        Text("This text will be truncated at two lines. It's long enough to demonstrate the truncation behavior with multiple lines of content.")
            .truncated(lineLimit: 2)
        
        Text("Reserved space truncation example that's quite long")
            .truncated(reservesSpace: true)
    }
    .padding()
}
