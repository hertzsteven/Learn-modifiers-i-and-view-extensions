//
//  ContentView.swift
//  Learn modifiers i and view extensions
//
//  Created by Steven Hertz on 10/19/25.
//

import SwiftUI

// MARK: - View Modifiers

struct StyledText: ViewModifier {
    var font: Font
    var weight: Font.Weight
    var color: Color
    var alignment: TextAlignment
    var lineLimit: Int?
    var lineSpacing: CGFloat?
    
    func body(content: Content) -> some View {
        content
            .font(font)
            .fontWeight(weight)
            .foregroundColor(color)
            .multilineTextAlignment(alignment)
            .lineLimit(lineLimit)
            .apply { view in
                if let spacing = lineSpacing {
                    view.lineSpacing(spacing)
                } else {
                    view
                }
            }
    }
}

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

// New: Emphasized text style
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

// New: Truncated text with ellipsis
struct TruncatedText: ViewModifier {
    var lineLimit: Int
    var reservesSpace: Bool
    
    func body(content: Content) -> some View {
        content
            .lineLimit(lineLimit)
            .truncationMode(.tail)
            .apply { view in
                if reservesSpace {
                    view.fixedSize(horizontal: false, vertical: true)
                } else {
                    view
                }
            }
    }
}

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
    
    // Helper for conditional modifiers
    @ViewBuilder
    func apply<V: View>(@ViewBuilder _ transform: (Self) -> V) -> some View {
        transform(self)
    }
}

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
