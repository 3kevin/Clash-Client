import SwiftUI

public enum ClashAccentRole: String, CaseIterable, Sendable {
    case blue
    case cyan
    case green
    case indigo
    case orange
    case pink
    case purple
    case teal

    public var color: Color {
        switch self {
        case .blue: .blue
        case .cyan: Color(red: 0.0, green: 0.78, blue: 0.78)
        case .green: .green
        case .indigo: Color(red: 0.30, green: 0.27, blue: 0.75)
        case .orange: .orange
        case .pink: .pink
        case .purple: .purple
        case .teal: Color(red: 0.19, green: 0.68, blue: 0.66)
        }
    }
}
