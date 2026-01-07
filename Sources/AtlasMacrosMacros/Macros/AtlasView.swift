//
//  AtlasView.swift
//  AtlasMacros
//
//  Created by Andres Duque on 31/12/25.
//

import SwiftSyntax
import SwiftSyntaxBuilder
import SwiftSyntaxMacros
import SwiftDiagnostics

public struct AtlasView: MemberMacro {
    public static func expansion(
        of attribute: AttributeSyntax,
        providingMembersOf declaration: some DeclGroupSyntax,
        conformingTo protocols: [TypeSyntax],
        in context: some MacroExpansionContext
    ) throws -> [DeclSyntax] {
        let creator: AtlasViewMacroCreator = .init()
        
        guard creator.validate(
            from: attribute,
            providingMembersOf: declaration,
            in: context
        ) else { return [] }

        return creator.create(
            from: attribute,
            providingMembersOf: declaration,
            in: context
        )
    }
}
