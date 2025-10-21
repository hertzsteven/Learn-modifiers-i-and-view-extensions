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
            VStack(alignment: .leading, spacing: 30) {
                
                // MARK: Text Styles
                VStack(alignment: .leading, spacing: 15) {
                    Text("Text Styles")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    Text("Main Title")
                        .titleStyle(alignment: .center)
                        .frame(maxWidth: .infinity)
                    
                    Text("Subtitle with custom alignment")
                        .headlineStyle(color: .blue, alignment: .center)
                        .frame(maxWidth: .infinity)
                    
                    Text("This is caption text")
                        .captionStyle()
                    
                    Text("Body text with line spacing and limit")
                        .styledText(lineLimit: 3, lineSpacing: 4)
                }
                
                Divider()
                
                // MARK: Decorative Styles
                VStack(alignment: .leading, spacing: 15) {
                    Text("Decorative Styles")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    HStack {
                        Text("NEW")
                            .emphasized(backgroundColor: .purple)
                        Text("SALE")
                            .emphasized(backgroundColor: .red)
                    }
                    
                    Text("Card with custom styling")
                        .textCard(
                            backgroundColor: .blue.opacity(0.1),
                            shadowRadius: 2,
                            padding: EdgeInsets(top: 20, leading: 20, bottom: 20, trailing: 20)
                        )
                    
                    Text("This is a very long text that will be truncated at one line with an ellipsis at the end")
                        .truncated()
                }
                
                Divider()
                
                // MARK: Semantic Styles
                VStack(alignment: .leading, spacing: 15) {
                    Text("Semantic Styles")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    Text("Error: Something went wrong")
                        .errorText()
                    
                    Text("Success: Operation completed")
                        .successText()
                    
                    Text("Warning: Check your input")
                        .warningText()
                    
                    Text("Enter your email...")
                        .placeholderText()
                }
                
                Divider()
                
                // MARK: Conditional Modifiers
                VStack(alignment: .leading, spacing: 15) {
                    Text("Conditional Modifiers")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    Text("With Border")
                        .ifBorder(true, color: .red)
                    
                    Text("Without Border")
                        .ifBorder(false, color: .red)
                }
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
}
