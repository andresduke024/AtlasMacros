//
//  AttributeSyntaxBuilder.swift
//  AtlasMacros
//
//  Created by Andres Duque on 6/01/26.
//

import SwiftSyntax

protocol AttributeSyntaxBuilder {
    func build() -> AttributeSyntax
}
