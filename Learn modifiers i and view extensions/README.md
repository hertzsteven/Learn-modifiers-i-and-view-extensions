# SwiftUI Modifiers & View Extensions

A well-organized collection of reusable SwiftUI view modifiers and extensions for text styling and common UI patterns.

## 📁 Project Structure

```
├── TextStylesModifiers/
│   ├── StyledText.swift        # Configurable text styling
│   ├── TitleStyle.swift        # Bold title preset
│   ├── HeadlineStyle.swift     # Semibold headline preset
│   └── CaptionStyle.swift      # Small caption preset
│
├── Decor/
│   ├── EmphasizedText.swift    # Pill-shaped badge style
│   └── TextCard.swift          # Card container with shadow
│
├── Semantic/
│   └── SemanticTextStyles.swift # Error, success, warning, placeholder
│
├── Utilities/
│   ├── ConditionalModifiers.swift  # if, ifLet, ifBorder helpers
│   └── TruncatedText.swift         # Text truncation with ellipsis
│
└── ContentView.swift           # Usage examples
```

## ✨ Features

### Text Style Modifiers
- **`.styledText()`** - Fully customizable text styling (font, weight, color, alignment, line limit, spacing)
- **`.titleStyle()`** - Large bold titles
- **`.headlineStyle()`** - Semibold section headers
- **`.captionStyle()`** - Small secondary text

### Decorative Modifiers
- **`.emphasized()`** - Pill-shaped badges (e.g., "NEW", "SALE")
- **`.textCard()`** - Padded card containers with shadows
- **`.truncated()`** - Text truncation with ellipsis

### Semantic Styles
- **`.errorText()`** - Red error messages
- **`.successText()`** - Green success messages
- **`.warningText()`** - Orange warnings
- **`.placeholderText()`** - Dimmed placeholder text

### Conditional Helpers
- **`.if(condition)`** - Apply modifiers conditionally
- **`.ifLet(value)`** - Apply modifiers when value is non-nil
- **`.ifBorder(condition)`** - Conditionally add borders
- **`.apply(transform)`** - Apply custom transformations

## 🎯 Usage Examples

```swift
// Text Styles
Text("Welcome")
    .titleStyle(color: .blue, alignment: .center)

Text("Section Header")
    .headlineStyle(color: .purple)

Text("Custom styling")
    .styledText(font: .title2, weight: .bold, color: .blue)

// Decorative
Text("NEW")
    .emphasized(backgroundColor: .red)

Text("Click here")
    .textCard(shadowRadius: 3)

// Semantic
Text("Error: Invalid input")
    .errorText()

Text("Success: Saved!")
    .successText()

// Conditional
Text("Bordered")
    .ifBorder(true, color: .red, width: 2)

Text("Styled")
    .if(isDarkMode) { view in
        view.foregroundColor(.white)
    }
```

## 🏗️ Architecture

Each modifier file follows a consistent structure:
1. **Modifier Struct** - The ViewModifier implementation
2. **View Extension** - Convenience method with documentation
3. **Preview** - Visual examples for testing

This co-location approach makes each file self-contained and easy to understand.

## 📝 Design Principles

- **Co-located code**: Extensions live with their modifiers
- **Comprehensive documentation**: All public APIs are documented
- **Preview-driven development**: Each modifier has visual examples
- **Semantic naming**: Clear, descriptive method names
- **Flexible defaults**: Sensible defaults with full customization

## 🔧 Customization

All modifiers accept parameters with sensible defaults. You can:
- Override colors, fonts, and sizes
- Customize padding and spacing
- Adjust alignment and line limits
- Combine multiple modifiers

## 🎓 Learning Resources

Check `ContentView.swift` for comprehensive examples organized by category:
- Text Styles
- Decorative Styles
- Semantic Styles
- Conditional Modifiers

Each modifier file includes a `#Preview` demonstrating various use cases.

---

**Created by Steven Hertz | 10/19/25**

