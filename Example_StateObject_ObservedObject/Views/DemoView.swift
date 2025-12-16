//
//  DemoView.swift
//  Example_StateObject_ObservedObject
//
//  Created by Eduardo Andrade on 16/12/25.
//

import SwiftUI

enum CurrentTab: Hashable {
    case incorrect
    case correct
    case comparison
    case withBindings
}

// MARK: - View Principal para Pruebas

struct DemoView: View {

    @State private var selectedTab: CurrentTab = .incorrect

    var body: some View {
        TabView(selection: $selectedTab) {
            Tab("❌ Incorrecto", systemImage: "xmark.circle", value: .incorrect) {
                ExampleIncorrect()
                    .tint(.blue)
            }

            Tab("✅ Correcto", systemImage: "checkmark.circle", value: .correct) {
                ExampleCorrect()
                    .tint(.blue)
            }

            Tab("Comparación", systemImage: "arrow.left.arrow.right", value: .comparison) {
                ComparisonView()
            }

            Tab("Con Bindings", systemImage: "arrow.down.forward.and.arrow.up.backward", value: .withBindings) {
                ExampleWithBindings()
            }
        }
        .tint(getColor(for: selectedTab))
    }

    private func getColor(for tab: CurrentTab) -> Color {
        switch tab {
        case .incorrect:
            .red
        case .correct:
            .green
        default:
            .blue
        }
    }
}

#Preview {
    DemoView()
}

/*
 INSTRUCCIONES PARA EJECUTAR:

 1. Ejecuta la app y prueba cada tab:
 - Tab 1: Demuestra el BUG con @ObservedObject
 - Tab 2: Demuestra el comportamiento CORRECTO con @StateObject
 - Tab 3: Comparación lado a lado
 - Tab 4: Demuestra cómo pasar propiedades correctamente

 2. Observa la consola de Xcode para ver los logs de creación/destrucción

 RESULTADOS ESPERADOS:

 Tab "❌ Incorrecto":
 - Cada vez que presionas "Actualizar Padre", el Instance ID cambia
 - El counter del hijo se resetea a 0
 - En la consola verás múltiples "ViewModel created" y "ViewModel destroyed"

 Tab "✅ Correcto":
 - El Instance ID permanece constante siempre
 - El counter del hijo se mantiene
 - En la consola verás solo un "ViewModel created" al inicio

 Tab "Comparación":
 - Permite ver ambos comportamientos lado a lado simultáneamente

 Tab "Con Bindings":
 - Demuestra que pasar propiedades vs instancias completas es independiente
 - El padre siempre usa @StateObject porque CREA la instancia
 - Los hijos usan @Binding, valores simples, o @ObservedObject según corresponda
 */
