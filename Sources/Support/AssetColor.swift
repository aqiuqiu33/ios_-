import SwiftUI

enum AssetColor: String, CaseIterable, Identifiable {
    case blue
    case green
    case orange
    case purple
    case cyan
    case pink
    case indigo
    case gray

    var id: String { rawValue }

    var color: Color {
        switch self {
        case .blue: return Color(red: 0 / 255, green: 122 / 255, blue: 255 / 255)
        case .green: return Color(red: 52 / 255, green: 199 / 255, blue: 123 / 255)
        case .orange: return Color(red: 255 / 255, green: 149 / 255, blue: 0 / 255)
        case .purple: return Color(red: 175 / 255, green: 82 / 255, blue: 222 / 255)
        case .cyan: return Color(red: 50 / 255, green: 173 / 255, blue: 230 / 255)
        case .pink: return Color(red: 255 / 255, green: 99 / 255, blue: 177 / 255)
        case .indigo: return Color(red: 88 / 255, green: 86 / 255, blue: 214 / 255)
        case .gray: return Color(red: 142 / 255, green: 142 / 255, blue: 147 / 255)
        }
    }
}

enum AssetIcon {
    static let all: [String] = [
        "cpu", "laptopcomputer", "headphones", "camera",
        "gamecontroller", "tshirt", "bag", "house",
        "car", "book", "star", "gift",
        "mug", "pills", "figure.run", "leaf",
        "paintpalette", "wrench"
    ]
}
