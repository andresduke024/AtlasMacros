// The Swift Programming Language
// https://docs.swift.org/swift-book

@attached(member, names: named(theme), named(router))
public macro AtlasView(
    theme: Bool = true,
    router: Bool = true
) = #externalMacro(
    module: "AtlasMacrosMacros",
    type: "AtlasView"
)
