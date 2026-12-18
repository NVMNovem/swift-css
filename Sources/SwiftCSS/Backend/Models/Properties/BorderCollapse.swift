//
//  BorderCollapse.swift
//  swift-css
//
//  Created by Damian Van de Kauter on 18/12/2026.
//

/// The CSS `border-collapse` declaration: whether a table's cells share their
/// borders or each keep their own.
///
/// ``BorderSpacing`` only takes effect on a table whose borders are
/// ``BorderCollapseValue/separate``.
public struct BorderCollapse: CSSProperty {

    public let name = "border-collapse"
    public let value: String

    public init(_ value: BorderCollapseValue) {
        self.value = value.rawValue
    }
}
