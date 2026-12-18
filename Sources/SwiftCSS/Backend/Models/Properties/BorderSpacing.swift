//
//  BorderSpacing.swift
//  swift-css
//
//  Created by Damian Van de Kauter on 18/12/2026.
//

/// The CSS `border-spacing` declaration: the space between adjacent table cells.
///
/// It only takes effect on a table with `border-collapse: separate`
/// (``BorderCollapse``).
///
/// ```swift
/// BorderCollapse(.separate)
/// BorderSpacing(.zero, .px(8))   // border-spacing: 0 8px;
/// ```
public struct BorderSpacing: CSSProperty {

    public let name = "border-spacing"
    public let value: String

    /// The same spacing horizontally and vertically.
    public init(_ spacing: Length) {
        self.value = spacing.rawValue
    }

    /// The horizontal spacing, then the vertical spacing, as CSS orders them.
    public init(_ horizontal: Length, _ vertical: Length) {
        self.value = "\(horizontal.rawValue) \(vertical.rawValue)"
    }
}
