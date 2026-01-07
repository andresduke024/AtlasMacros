//
//  EnvironmentObjectAttributSyntaxBuilder.swift
//  AtlasMacros
//
//  Created by Andres Duque on 6/01/26.
//

import SwiftSyntax

struct EnvironmentObjectAttributSyntaxBuilder: AttributeSyntaxBuilder {
    func build() -> AttributeSyntax {
        AttributeSyntax(
            attributeName: IdentifierTypeSyntax(
                name: .identifier("EnvironmentObject")
            )
        )
    }
}
