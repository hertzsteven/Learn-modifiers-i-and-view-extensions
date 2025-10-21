//
//  ConditionalModifiers.swift
//  Learn modifiers i and view extensions
//
//  Created by Steven Hertz on 10/19/25.
//

import SwiftUI

// MARK: - Conditional View Modifiers

extension View {
    /// Conditionally applies a transformation to the view.
    /// - Parameters:
    ///   - condition: The condition to evaluate
    ///   - transform: The transformation to apply if condition is true
    @ViewBuilder
    func `if`(_ condition: Bool, transform: (Self) -> some View) -> some View {
        if condition {
            transform(self)
        } else {
            self
        }
    }
    
    /// Conditionally applies a transformation when a value is non-nil.
    /// - Parameters:
    ///   - value: An optional value to unwrap
    ///   - transform: The transformation to apply with the unwrapped value
    @ViewBuilder
    func ifLet<T>(_ value: T?, transform: (Self, T) -> some View) -> some View {
        if let v = value {
            transform(self, v)
        } else {
            self
        }
    }
    
    /// Conditionally applies a border to the view.
    /// - Parameters:
    ///   - shouldApply: Whether to apply the border
    ///   - color: The border color (default: `.blue`)
    ///   - width: The border width (default: `2`)
    @ViewBuilder
    func ifBorder(
        _ shouldApply: Bool,
        color: Color = .blue,
        width: CGFloat = 2
    ) -> some View {
        if shouldApply {
            self.border(color, width: width)
        } else {
            self
        }
    }
    
    /// Helper for applying custom transformations to views.
    @ViewBuilder
    func apply<V: View>(@ViewBuilder _ transform: (Self) -> V) -> some View {
        transform(self)
    }
}

// MARK: - Preview

#Preview {
    VStack(spacing: 20) {
        Text("Conditional border (true)")
            .ifBorder(true, color: .red)
        
        Text("No border (false)")
            .ifBorder(false, color: .red)
        
        Text("Using if modifier")
            .if(true) { view in
                view.foregroundColor(.blue)
            }
        
        Text("Using ifLet")
            .ifLet(Optional(5)) { view, spacing in
                view.padding(CGFloat(spacing))
            }
    }
    .padding()
}

