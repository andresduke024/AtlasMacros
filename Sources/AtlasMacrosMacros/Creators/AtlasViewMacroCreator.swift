//
//  AtlasViewMacroCreator.swift
//  AtlasMacros
//
//  Created by Andres Duque on 5/01/26.
//

import SwiftDiagnostics
import SwiftSyntax
import SwiftSyntaxBuilder
import SwiftSyntaxMacros

struct AtlasViewMacroCreator: AtlasMacroCreator {
    
    private enum AtlasViewMember: String, CaseIterable {
        case theme
        case router
    }
     
    func validate(
        from attribute: AttributeSyntax,
        providingMembersOf declaration: some DeclGroupSyntax,
        in context: some MacroExpansionContext
    ) -> Bool {
        guard Utils.isSwiftUIView(declaration) else {
            diagnoseViewConstraintError(providingMembersOf: declaration, context: context)
            return false
        }
        
        return true
    }
    
    func create(
        from attribute: AttributeSyntax,
        providingMembersOf declaration: some DeclGroupSyntax,
        in context: some MacroExpansionContext
    ) -> [DeclSyntax] {
        let arguments = attribute.arguments?.as(LabeledExprListSyntax.self)
        
        return AtlasViewMember.allCases.compactMap { member in
            getMember(from: arguments, for: member)
        }
    }
    
    private func getMember(
        from arguments: LabeledExprListSyntax?,
        for member: AtlasViewMember
    ) -> DeclSyntax? {
        let canIncludeMember = Utils.getBoolArgument(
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
        let builder = switch member {
            case .theme: buildThemeMember()
            case .router: buildRouterMember()
        }
        
        return builder.build()
    }
    
    private func buildThemeMember() -> DeclarativeSyntaxBuilder {
        let memberName = "theme"
        
        let environmentAttribute = EnvironmentAttributeSyntaxBuilder(
            environmentKeyPathName: memberName
        )
        
        return PrivateVariableDeclSyntaxBuilder(
            attribute: environmentAttribute,
            name: memberName,
            type: "ThemeManager"
        )
    }
    
    private func buildRouterMember() -> DeclarativeSyntaxBuilder {
        return PrivateVariableDeclSyntaxBuilder(
            attribute: EnvironmentObjectAttributSyntaxBuilder(),
            name: "router",
            type: "Router"
        )
    }
    
    private func diagnoseViewConstraintError(
        providingMembersOf declaration: some DeclGroupSyntax,
        context: some MacroExpansionContext
    ) {
        Utils.diagnoseError(
            providingMembersOf: declaration,
            context: context,
            message: AtlasViewDiagnosticMessage()
        )
    }
}
