//
//  AtlasViewMacroCreator.swift
//  AtlasMacros
//
//  Created by Andres Duque on 5/01/26.
//

import SwiftSyntax
import SwiftSyntaxBuilder
import SwiftSyntaxMacros
import SwiftDiagnostics

struct AtlasViewMacroCreator: AtlasMacroArgumentsBuilder, AtlasMacroTypeConstraints {
    
    private var themeMember: DeclSyntax {
        DeclSyntax(
        """
        @Environment(\\.theme)
        private var theme: ThemeManager
        """
        )
    }
    
    private var routerMember: DeclSyntax {
        DeclSyntax(
        """
        @EnvironmentObject
        private var router: Router
        """
        )
    }
    
    func getMember(
        from arguments: LabeledExprListSyntax?,
        for member: AtlasViewMember
    ) -> DeclSyntax? {
        let canIncludeMember = boolArgument(
            named: member.rawValue,
            in: arguments,
            defaultValue: true
        )

        guard canIncludeMember else { return nil }
        
        return buildMember(member)
    }
    
    private func buildMember(
        _ member: AtlasViewMember
    ) -> DeclSyntax {
        switch member {
        case .theme: themeMember
        case .router: routerMember
        }
    }

    func diagnoseViewConstraintError(
        providingMembersOf declaration: some DeclGroupSyntax,
        context: some MacroExpansionContext
    ) {
        let diagnostic = Diagnostic(
            node: Syntax(declaration),
            message: AtlasViewDiagnosticMessage()
        )
        
        context.diagnose(diagnostic)
    }
}
