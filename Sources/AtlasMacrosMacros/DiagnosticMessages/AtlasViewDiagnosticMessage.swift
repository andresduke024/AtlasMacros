//
//  AtlasViewDiagnosticMessage.swift
//  AtlasMacros
//
//  Created by Andres Duque on 31/12/25.
//

import SwiftDiagnostics

struct AtlasViewDiagnosticMessage: DiagnosticMessage {
    let severity: DiagnosticSeverity = .error
    
    let message: String = "@AtlasView solo puede usarse en tipos que conformen a View"
    
    let diagnosticID = MessageID(domain: "AtlasView", id: "InvalidUsage")
}
