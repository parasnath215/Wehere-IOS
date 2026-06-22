import SwiftUI

extension Color {
    static let weHereTheme = WeHereTheme()
}

struct WeHereTheme {
    // MARK: - Backgrounds
    // Warm Off-White/Cream (#FDFBF7) in light mode, Deep Soothing Navy in dark mode
    let background = Color(UIColor { traitCollection in
        return traitCollection.userInterfaceStyle == .dark ? 
            UIColor(red: 0.05, green: 0.08, blue: 0.12, alpha: 1.0) : // Deep Navy
            UIColor(red: 0.99, green: 0.98, blue: 0.97, alpha: 1.0)   // #FDFBF7
    })
    
    // Card Backgrounds - slightly elevated from the background
    let cardBackground = Color(UIColor { traitCollection in
        return traitCollection.userInterfaceStyle == .dark ? 
            UIColor(red: 0.10, green: 0.14, blue: 0.20, alpha: 1.0) : // Elevated Navy
            UIColor.white
    })

    // MARK: - Brand Colors
    // Soft Sky Blue (#4A90E2 to #89CFF0) - For buttons, highlights, primary branding
    let primary = Color(red: 0.29, green: 0.56, blue: 0.89)
    let primaryLight = Color(red: 0.54, green: 0.81, blue: 0.94)
    
    // Sage Green - For positive actions (connecting, active status)
    let sageGreen = Color(red: 0.55, green: 0.71, blue: 0.55)
    
    // Warm Accent - For gentle warnings or secondary soft calls to action
    let warmPeach = Color(red: 0.95, green: 0.77, blue: 0.65)
    
    // MARK: - Text Colors
    // High contrast for WCAG accessibility, but softened slightly from pure black/white
    let textPrimary = Color(UIColor { traitCollection in
        return traitCollection.userInterfaceStyle == .dark ?
            UIColor(red: 0.95, green: 0.95, blue: 0.96, alpha: 1.0) : // Off-white
            UIColor(red: 0.15, green: 0.15, blue: 0.15, alpha: 1.0)   // Soft black
    })
    
    let textSecondary = Color(UIColor { traitCollection in
        return traitCollection.userInterfaceStyle == .dark ?
            UIColor(red: 0.65, green: 0.70, blue: 0.75, alpha: 1.0) : // Muted light blue/gray
            UIColor(red: 0.40, green: 0.40, blue: 0.45, alpha: 1.0)   // Muted dark gray
    })
}
