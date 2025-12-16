//
//  ExampleWithBindings.swift
//  Example_StateObject_ObservedObject
//
//  Created by Eduardo Andrade on 16/12/25.
//

import SwiftUI

// MARK: - EJEMPLO ADICIONAL: Demostración con pasar propiedades

struct ExampleWithBindings: View {
    var body: some View {
        NavigationStack {
            ParentViewWithBindings()
                .navigationTitle("Pasar Propiedades")
        }
    }
}

struct ParentViewWithBindings: View {
    // ✅ CORRECTO: El padre CREA con @StateObject
    @StateObject private var viewModel = ViewModel()
    @State private var parentCounter = 0

    var body: some View {
        ScrollView {
            VStack(spacing: 30) {
                Text("Padre - Propietario del ViewModel")
                    .font(.title2)
                    .bold()

                Text("Parent Counter: \(parentCounter)")
                Button("Actualizar Padre") {
                    parentCounter += 1
                }
                .buttonStyle(.borderedProminent)

                Text("ViewModel ID: \(viewModel.objectId)")
                    .font(.caption)
                    .padding(5)
                    .background(.green.opacity(0.1))
                    .cornerRadius(5)

                Divider()

                Text("Hijos que reciben propiedades individuales:")
                    .font(.headline)

                // OPCIÓN 1: Pasar Binding a propiedad
                ChildViewWithBinding(counter: $viewModel.counter)

                // OPCIÓN 2: Pasar valor simple (solo lectura)
                ChildViewWithValue(counter: viewModel.counter)

                // OPCIÓN 3: Pasar la instancia completa
                ChildViewReceivingInstance(viewModel: viewModel)

                Text("✅ Nota: El padre usa @StateObject porque CREA la instancia. Los hijos usan @Binding, propiedades simples, o @ObservedObject según lo que reciban.")
                    .font(.caption)
                    .foregroundColor(.green)
                    .multilineTextAlignment(.center)
                    .padding()
            }
            .padding()
        }
    }
}

#Preview {
    ExampleWithBindings()
}
