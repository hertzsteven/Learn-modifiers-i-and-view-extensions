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
