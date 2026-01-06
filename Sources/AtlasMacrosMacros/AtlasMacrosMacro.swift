import SwiftCompilerPlugin
import SwiftSyntax
import SwiftSyntaxBuilder
import SwiftSyntaxMacros

@main
struct AtlasMacrosPlugin: CompilerPlugin {
    let providingMacros: [Macro.Type] = [
        AtlasView.self
    ]
}
