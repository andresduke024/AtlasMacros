//
//  DeclarativeSyntaxBuilder.swift
//  AtlasMacros
//
//  Created by Andres Duque on 6/01/26.
//

import SwiftSyntax

protocol DeclarativeSyntaxBuilder {
    func build() -> DeclSyntax
}
