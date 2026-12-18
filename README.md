# SwiftCSS

[![CI](https://github.com/NVMNovem/swift-css/actions/workflows/ci.yml/badge.svg)](https://github.com/NVMNovem/swift-css/actions/workflows/ci.yml)
[![CI Swift Embedded](https://github.com/NVMNovem/swift-css/actions/workflows/ci-embedded.yml/badge.svg)](https://github.com/NVMNovem/swift-css/actions/workflows/ci-embedded.yml)
[![Swift 6.3+](https://img.shields.io/badge/Swift-6.3%2B-F05138?logo=swift&logoColor=white)](https://www.swift.org)
[![Platforms](https://img.shields.io/badge/platforms-macOS%2010.15%2B%20%7C%20Linux-blue)](Package.swift)
[![Embedded Swift](https://img.shields.io/badge/Embedded%20Swift-Wasm-F05138?logo=swift&logoColor=white)](#embedded-swift)

Build CSS stylesheets with a typed Swift result-builder DSL and render them to
CSS text.

SwiftCSS models CSS as Swift data: `StyleSheet`, `Rule`, selectors, at-rules
and typed property wrappers such as `Display` and `Padding`. They lower into a
concrete `CSSNode` enum, which renderers traverse without existentials, dynamic
casts or reflection, so the package also builds for Embedded Swift.

## Requirements

- Swift 6.3 or later (Swift 6 language mode)
- macOS 10.15+ or Linux

## Installation

Add SwiftCSS to your `Package.swift` with Swift Package Manager. The package
has no tagged releases yet, so depend on the `main` branch:

```swift
dependencies: [
    .package(url: "https://github.com/NVMNovem/swift-css.git", branch: "main"),
],
targets: [
    .target(
        name: "MyTarget",
        dependencies: [
            .product(name: "SwiftCSS", package: "swift-css"),
        ]
    ),
]
```

## Usage

```swift
import SwiftCSS

let stylesheet = StyleSheet {
    Rule(.element("body")) {
        Margin(.zero)
        FontFamily("system-ui, sans-serif")
        Color(.hex("111827"))
    }

    Rule(.class("card")) {
        Display(.flex)
        Padding(.px(24))
        FontWeight(.weight(700))
    }

    Rule(.class("button"), .hover) {
        Transform("translateY(-1px)")
    }

    Media(.maxWidth(.px(760))) {
        Rule(.class("card")) {
            Display(.block)
        }
    }
}

let css = stylesheet.render()
```

Besides `Media`, the DSL supports `Supports`, `Layer`, `LayerOrder` and
`Keyframes`. Use `RawProperty` for a declaration that has no dedicated
property wrapper yet.

### Rendering

```swift
let pretty = stylesheet.render()
let compact = stylesheet.render(prettyPrinted: false)

// Custom options or an explicit renderer
let renderer = CSSStringRenderer(
    options: CSSRenderOptions(prettyPrinted: true, indentation: "  ")
)
let output = renderer.render(stylesheet)

// Stable debug dump of the node tree
let dump = CSSTreeDumpRenderer().render(stylesheet)
```

Custom renderers conform to `CSSRendererProtocol` and consume the same
`CSSNode` tree.

## Documentation

The DocC catalog in
[`Sources/SwiftCSS/SwiftCSS.docc`](Sources/SwiftCSS/SwiftCSS.docc) covers
[building stylesheets](Sources/SwiftCSS/SwiftCSS.docc/Building-Stylesheets.md),
[CSS properties](Sources/SwiftCSS/SwiftCSS.docc/CSS-Properties.md) and
[rendering](Sources/SwiftCSS/SwiftCSS.docc/Rendering-CSS.md).

## Embedded Swift

SwiftCSS builds with the Embedded Swift SDK for WebAssembly. With a
Swift 6.3.3 toolchain and the matching
[Swift SDK for Wasm](https://www.swift.org/documentation/articles/wasm-getting-started.html)
installed:

```bash
swift build --swift-sdk swift-6.3.3-RELEASE_wasm-embedded
```

The [CI Swift Embedded](.github/workflows/ci-embedded.yml) workflow runs this
build on every push and pull request.

## Development

```bash
swift build
```

```bash
swift test
```

[CI](.github/workflows/ci.yml) builds and tests the package on Linux and macOS.

## Architecture

See [ARCHITECTURE.md](ARCHITECTURE.md) for the two-layer design: the public
DSL, the concrete `CSSNode` AST, and the renderer boundary.
