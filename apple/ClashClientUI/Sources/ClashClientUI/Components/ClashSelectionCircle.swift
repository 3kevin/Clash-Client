import SwiftUI

 
 
 
 
 
 
 
 
 
 
 
 
public struct ClashSelectionCircle: View {
    public let isSelected: Bool

    public init(isSelected: Bool) { self.isSelected = isSelected }

    public var body: some View {
        Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
            .font(.title3)
            .symbolRenderingMode(.palette)
            .foregroundColor(isSelected ? Color.white : Color(UIColor.secondaryLabel))
            .frame(width: 24, height: 24)
            .accessibilityHidden(true)
    }
}
