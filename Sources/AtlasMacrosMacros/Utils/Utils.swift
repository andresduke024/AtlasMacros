//
//  Utils.swift
//  AtlasMacros
//
//  Created by Andres Duque on 6/01/26.
//

import SwiftDiagnostics
import SwiftSyntax
import SwiftSyntaxBuilder
import SwiftSyntaxMacros

struct Utils {
    static func getBoolArgument(
        named name: String,
        in arguments: LabeledExprListSyntax?,
        defaultValue: Bool
    ) -> Bool {
        guard
            let arguments,
            let argument = arguments.first(where: { $0.label?.text == name }),
            let literal = argument.expression.as(BooleanLiteralExprSyntax.self)
        else {
            return defaultValue
        }

        return literal.literal.tokenKind == .keyword(.true)
    }
    
    static func isSwiftUIView(
        _ declaration: some DeclGroupSyntax
    ) -> Bool {
        let result = declaration.inheritanceClause?
            .inheritedTypes
            .contains(
                where: { $0.type.trimmedDescription == "View" }
            )
        
        return result == true
    }
    
    static func diagnoseError(
        providingMembersOf declaration: some DeclGroupSyntax,
        context: some MacroExpansionContext,
        message: DiagnosticMessage
    ) {
        let diagnostic = Diagnostic(
            node: Syntax(declaration),
            message: message
        )

        context.diagnose(diagnostic)
    }
}
