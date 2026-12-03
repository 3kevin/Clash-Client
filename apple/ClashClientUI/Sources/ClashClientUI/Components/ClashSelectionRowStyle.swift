import SwiftUI

public extension View {
     
     
     
     
     
    @ViewBuilder
    func clashSelectionRowStyle() -> some View {
#if os(macOS)
        self
            .buttonStyle(.plain)
            .foregroundColor(.primary)
#else
        self
#endif
    }
}
