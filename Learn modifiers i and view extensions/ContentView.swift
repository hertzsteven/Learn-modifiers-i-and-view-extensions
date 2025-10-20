//
//  ContentView.swift
//  Learn modifiers i and view extensions
//
//  Created by Steven Hertz on 10/19/25.
//

import SwiftUI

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
                
                Text("Bordered Text")
                    .ifBorder(true, color: .red)
                    
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
}
