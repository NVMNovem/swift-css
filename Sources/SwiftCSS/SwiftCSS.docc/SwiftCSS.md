# SwiftCSS

Build CSS stylesheets with a Swift result-builder DSL.

## Overview

SwiftCSS models CSS as Swift data. Use ``StyleSheet`` as the root, add
qualified rules with ``Rule``, choose typed property wrappers such as
``Display`` and ``Padding``, and pass the model to a renderer for formatted CSS,
compact CSS, or debug output.

```swift
import SwiftCSS

let stylesheet = StyleSheet {
    Rule(.class("card")) {
        Display(.flex)
        Position(.relative)
        Width(.percent(100))
        Height(.auto)
        BackgroundColor(.css("var(--panel)"))
        BorderColor(.clear)
        Padding(.px(24))
        FontWeight(.weight(700))
    }

    Media(.maxWidth(.px(760))) {
        Rule(.class("card")) {
            Display(.block)
        }
    }
}

let css = stylesheet.render()
```

SwiftCSS keeps first-class declarations intentionally simple: each property
stores a CSS property name and value, while reusable value wrappers provide
typed construction for common CSS units and keywords. ``CSSStringRenderer`` owns
CSS text output. Use ``RawProperty`` when the package does not yet expose a
dedicated property wrapper.

## Topics

### Getting Started

- <doc:Building-Stylesheets>
- <doc:Architecture>
- <doc:CSS-Properties>
- <doc:Rendering-CSS>
- <doc:Embedded-Compatibility>
- <doc:Previewing-DocC>

### Stylesheets and Rules

- ``StyleSheet``
- ``Rule``
- ``SelectorPart``
- ``CSSBuilder``
- ``CSSPropertyBuilder``

### At-Rules

- ``Media``
- ``MediaRule``
- ``MediaCondition``
- ``Supports``
- ``SupportsCondition``
- ``Layer``
- ``LayerOrder``
- ``Keyframes``
- ``Keyframe``
- ``KeyframeSelector``

### CSS Properties

- ``CSSProperty``
- ``RawProperty``
- ``AlignItems``
- ``AlignSelf``
- ``AspectRatio``
- ``BackdropFilter``
- ``BackgroundColor``
- ``Border``
- ``BorderBottom``
- ``BorderBottomLeftRadius``
- ``BorderBottomRightRadius``
- ``BorderCollapse``
- ``BorderColor``
- ``BorderLeft``
- ``BorderRadius``
- ``BorderRight``
- ``BorderSpacing``
- ``BorderStyle``
- ``BorderTop``
- ``BorderTopLeftRadius``
- ``BorderTopRightRadius``
- ``BorderWidth``
- ``Bottom``
- ``BoxShadow``
- ``BoxSizing``
- ``Color``
- ``ColumnGap``
- ``Cursor``
- ``Display``
- ``FlexBasis``
- ``FlexGrow``
- ``FlexShrink``
- ``FlexWrap``
- ``FontFamily``
- ``FontSize``
- ``FontWeight``
- ``Gap``
- ``GridArea``
- ``GridTemplateColumns``
- ``GridTemplateRows``
- ``Height``
- ``Inset``
- ``JustifyContent``
- ``JustifyItems``
- ``Left``
- ``LetterSpacing``
- ``LineClamp``
- ``LineHeight``
- ``Margin``
- ``MaxHeight``
- ``MaxWidth``
- ``MinHeight``
- ``MinWidth``
- ``ObjectFit``
- ``ObjectPosition``
- ``Opacity``
- ``Outline``
- ``Overflow``
- ``Padding``
- ``PointerEvents``
- ``Position``
- ``Resize``
- ``Right``
- ``RowGap``
- ``ScrollMarginTop``
- ``ScrollbarWidth``
- ``TextAlign``
- ``TextDecoration``
- ``TextOverflow``
- ``TextTransform``
- ``Top``
- ``Transform``
- ``Transition``
- ``TransitionDuration``
- ``WhiteSpace``
- ``WebkitBoxOrient``
- ``WebkitLineClamp``
- ``Width``
- ``WordBreak``
- ``ZIndex``

### CSS Values

- ``CSSValue``
- ``Length``
- ``LineHeightValue``
- ``Percentage``
- ``Color``
- ``Time``
- ``Angle``
- ``AlignItemsValue``
- ``BorderCollapseValue``
- ``BoxOrientValue``
- ``AlignSelfValue``
- ``BoxSizingValue``
- ``CursorValue``
- ``DisplayValue``
- ``FlexWrapValue``
- ``JustifyContentValue``
- ``JustifyItemsValue``
- ``ObjectFitValue``
- ``OutlineValue``
- ``OverflowValue``
- ``PointerEventsValue``
- ``PositionValue``
- ``ResizeValue``
- ``ScrollbarWidthValue``
- ``TextAlignValue``
- ``TextDecorationValue``
- ``TextOverflowValue``
- ``TextTransformValue``
- ``WhiteSpaceValue``
- ``WordBreakValue``
- ``CSSColorSchemePreference``
- ``CSSReducedMotionPreference``

### Rendering

- ``CSSNode``
- ``CSSNodeConvertible``
- ``CSSDeclaration``
- ``CSSDeclarationConvertible``
- ``CSSRenderable``
- ``CSSRendererProtocol``
- ``CSSStringRenderer``
- ``CSSTreeDumpRenderer``
- ``CSSRenderOptions``
