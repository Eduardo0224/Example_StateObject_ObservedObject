//
//  ComparisonView.swift
//  Example_StateObject_ObservedObject
//
//  Created by Eduardo Andrade on 16/12/25.
//

import SwiftUI

// MARK: - COMPARACIÓN LADO A LADO

struct ComparisonView: View {
    @State private var parentCounter = 0

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    // Control del padre
                    VStack(spacing: 10) {
                        Text("Control del Padre")
                            .font(.title2)
                            .bold()

                        Text("Counter: \(parentCounter)")
                            .font(.title)

                        Button("Actualizar Padre (Re-render)") {
                            parentCounter += 1
                        }
                        .buttonStyle(.borderedProminent)

                        Text("Presiona este botón para forzar que el padre se redibuje")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    .padding()
                    .background(.blue.opacity(0.1))
                    .cornerRadius(10)

                    Divider()

                    // Comparación lado a lado
                    HStack(alignment: .top, spacing: 15) {
                        // Versión incorrecta
                        VStack {
                            Text("❌ @ObservedObject")
                                .font(.headline)
                                .foregroundColor(.red)

                            ChildViewWithObservedObject()
                        }
                        .frame(maxWidth: .infinity)

                        // Versión correcta
                        VStack {
                            Text("✅ @StateObject")
                                .font(.headline)
                                .foregroundColor(.green)

                            ChildViewWithStateObject()
                        }
                        .frame(maxWidth: .infinity)
                    }

                    // Instrucciones
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Instrucciones de Prueba:")
                            .font(.headline)
                            .bold()

                        Text("1. Incrementa ambos contadores hijos varias veces")
                        Text("2. Presiona 'Actualizar Padre' para re-renderizar")
                        Text("3. Observa cómo el lado izquierdo (❌) pierde su estado y cambia de Instance ID")
                        Text("4. Observa cómo el lado derecho (✅) mantiene su estado y el mismo Instance ID")
                    }
                    .font(.caption)
                    .padding()
                    .background(.gray.opacity(0.1))
                    .cornerRadius(10)
                }
                .padding()
            }
            .navigationTitle("Comparación")
        }
    }
}

#Preview {
    ComparisonView()
}
