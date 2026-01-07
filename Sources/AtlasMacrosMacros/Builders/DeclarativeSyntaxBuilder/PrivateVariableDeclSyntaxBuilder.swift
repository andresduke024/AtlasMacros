//
//  PrivateVariableDeclSyntaxBuilder.swift
//  AtlasMacros
//
//  Created by Andres Duque on 6/01/26.
//

import SwiftSyntax

struct PrivateVariableDeclSyntaxBuilder: DeclarativeSyntaxBuilder {
    private let attribute: AttributeSyntaxBuilder
    private let name: String
    private let type: String
    
    init(
        attribute: AttributeSyntaxBuilder,
        name: String,
        type: String
    ) {
        self.attribute = attribute
        self.name = name
        self.type = type
    }
    
    func build() -> DeclSyntax {
        let variableSintax = VariableDeclSyntax(
            attributes: AttributeListSyntax { attribute.build() },
            modifiers: buildModifiers(),
            bindingSpecifier: .keyword(.var),
            bindings: PatternBindingListSyntax { buildBinding() }
        )
        
        return DeclSyntax(variableSintax)
    }
    
    private func buildModifiers() -> DeclModifierListSyntax {
        DeclModifierListSyntax {
            DeclModifierSyntax(name: .keyword(.private))
        }
    }
    
    private func buildBinding() -> PatternBindingSyntax {
        PatternBindingSyntax(
            pattern: IdentifierPatternSyntax(
                identifier: .identifier(name)
            ),
            typeAnnotation: TypeAnnotationSyntax(
                type: IdentifierTypeSyntax(name: .identifier(type))
            )
        )
    }
}
