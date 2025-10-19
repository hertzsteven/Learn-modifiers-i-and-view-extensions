//
//  ContentView.swift
//  Learn modifiers i and view extensions
//
//  Created by Steven Hertz on 10/19/25.
//

import SwiftUI


// MARK: - View Extension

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
}



// MARK: - Example Usage

struct ContentView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text("Main Title")
                    .titleStyle(alignment: .center)
                
                Text("Subtitle with custom alignment")
                    .headlineStyle(color: .blue, alignment: .center)
                
                Text("Body text with line spacing and limit")
                    .styledText(lineLimit: 3, lineSpacing: 4)
                
                Text("Emphasized inline text")
                    .emphasized(backgroundColor: .purple)
                
                Text("This is a very long text that will be truncated at one line with an ellipsis at the end")
                    .truncated()
                
                Text("Card with custom padding and shadow")
                    .textCard(
                        backgroundColor: .blue.opacity(0.1),
                        shadowRadius: 2,
                        padding: EdgeInsets(top: 20, leading: 20, bottom: 20, trailing: 20)
                    )
                
                // Semantic styles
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
    }
}

#Preview {
    ContentView()
}
