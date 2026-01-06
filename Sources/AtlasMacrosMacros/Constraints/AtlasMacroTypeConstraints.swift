//
//  AtlasMacroTypeConstraints.swift
//  AtlasMacros
//
//  Created by Andres Duque on 5/01/26.
//

import SwiftSyntax

protocol AtlasMacroTypeConstraints {
    func isSwiftUIView(
        _ declaration: some DeclGroupSyntax
    ) -> Bool
}

extension AtlasMacroTypeConstraints {
    func isSwiftUIView(
        _ declaration: some DeclGroupSyntax
    ) -> Bool {
        declaration.inheritanceClause?
            .inheritedTypes
            .contains(where: {
                $0.type.trimmedDescription == "View"
            }) == true
    }
}
