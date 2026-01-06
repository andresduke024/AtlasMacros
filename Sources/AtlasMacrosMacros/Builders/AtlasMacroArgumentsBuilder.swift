//
//  AtlasMacroArgumentsBuilder.swift
//  AtlasMacros
//
//  Created by Andres Duque on 31/12/25.
//

import SwiftSyntax

protocol AtlasMacroArgumentsBuilder {
    func boolArgument(
        named name: String,
        in arguments: LabeledExprListSyntax?,
        defaultValue: Bool
    ) -> Bool
}

extension AtlasMacroArgumentsBuilder {
    func boolArgument(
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
}
