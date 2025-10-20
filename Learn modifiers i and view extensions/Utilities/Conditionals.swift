//
//  File.swift
//  Learn modifiers i and view extensions
//
//  Created by Steven Hertz on 10/19/25.
//

import SwiftUI
    
extension View {
    /// Applies `transform` when `condition` is true; otherwise returns `self`.
    @ViewBuilder
    func `if`(_ condition: Bool, transform: (Self) -> some View) -> some View {
        if condition {
            transform(self)
        } else {
            self
        }
    }
    
    /// Applies `transform` when `value` is non-nil, passing the unwrapped value.
    @ViewBuilder
    func ifLet<T>(_ value: T?, transform: (Self, T) -> some View) -> some View {
        if let v = value {
            transform(self, v)
        } else {
            self
        }
    }
    @ViewBuilder
    func `ifBorder` (_ shouldApply: Bool,
                     color: Color = .blue,
                     width: CGFloat = 2)
    -> some View {
        if shouldApply {
            self.border(color, width: width)
            
        } else {
            self
        }
    }
    
}
