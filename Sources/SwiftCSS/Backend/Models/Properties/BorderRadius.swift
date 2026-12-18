//
//  BorderRadius.swift
//  swift-css
//
//  Created by Damian Van de Kauter on 07/06/2026.
//

public struct BorderRadius: CSSProperty {
    
    public let name = "border-radius"
    public let value: String
    
    public init(_ value: Length) {
        self.value = value.rawValue
    }
}

/// The CSS `border-top-left-radius` declaration.
public struct BorderTopLeftRadius: CSSProperty {

    public let name = "border-top-left-radius"
    public let value: String

    public init(_ value: Length) {
        self.value = value.rawValue
    }
}

/// The CSS `border-top-right-radius` declaration.
public struct BorderTopRightRadius: CSSProperty {

    public let name = "border-top-right-radius"
    public let value: String

    public init(_ value: Length) {
        self.value = value.rawValue
    }
}

/// The CSS `border-bottom-left-radius` declaration.
public struct BorderBottomLeftRadius: CSSProperty {

    public let name = "border-bottom-left-radius"
    public let value: String

    public init(_ value: Length) {
        self.value = value.rawValue
    }
}

/// The CSS `border-bottom-right-radius` declaration.
public struct BorderBottomRightRadius: CSSProperty {

    public let name = "border-bottom-right-radius"
    public let value: String

    public init(_ value: Length) {
        self.value = value.rawValue
    }
}
