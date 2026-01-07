//
//  EnvironmentAttributeSyntaxBuilder.swift
//  AtlasMacros
//
//  Created by Andres Duque on 6/01/26.
//

import SwiftSyntax

struct EnvironmentAttributeSyntaxBuilder: AttributeSyntaxBuilder {

    private let environmentKeyPathName: String

    init(
        environmentKeyPathName: String
    ) {
        self.environmentKeyPathName = environmentKeyPathName
    }

    func build() -> AttributeSyntax {
        let keyPathSyntax = buildKeyPathSyntax()

        let arguments = AttributeSyntax.Arguments.argumentList(
            LabeledExprListSyntax {
                LabeledExprSyntax(
                    expression: ExprSyntax(keyPathSyntax)
                )
            }
        )

        return AttributeSyntax(
            atSign: .atSignToken(),
            attributeName: IdentifierTypeSyntax(
                name: .identifier("Environment")
            ),
            leftParen: .leftParenToken(),
            arguments: arguments,
            rightParen: .rightParenToken()
        )
    }

    private func buildKeyPathSyntax() -> KeyPathExprSyntax {
        let propertyComponent = KeyPathPropertyComponentSyntax(
            declName: DeclReferenceExprSyntax(
                baseName: .identifier(environmentKeyPathName)
            )
        )

        return KeyPathExprSyntax(
            backslash: .backslashToken(),
            components: KeyPathComponentListSyntax {
                KeyPathComponentSyntax(
                    period: .periodToken(),
                    component: .property(propertyComponent)
                )
            }
        )
    }
}
