//
//  ViewModel.swift
//  Example_StateObject_ObservedObject
//
//  Created by Eduardo Andrade on 16/12/25.
//

import SwiftUI
internal import Combine

// MARK: - ViewModel con identificador único visible

final class ViewModel: ObservableObject {

    // Identificador único de la instancia
    var objectId: String {
        // Usa ObjectIdentifier para obtener un ID único de memoria
        let id = ObjectIdentifier(self).debugDescription
        // Extrae solo los últimos 8 caracteres para legibilidad
        return String(id.suffix(8))
    }

    // Contador para demostrar pérdida de estado
    @Published var counter: Int = 0

    // Timestamp de creación para demostrar cuándo se crea
    let createdAt: Date = Date()

    init() {
        print("✅ ViewModel created at \(createdAt) with ID: \(objectId)")
    }

    deinit {
        print("❌ ViewModel destroyed - ID: \(objectId)")
    }
}
