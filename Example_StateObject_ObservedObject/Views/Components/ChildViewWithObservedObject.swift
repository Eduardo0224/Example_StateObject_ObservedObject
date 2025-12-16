//
//  ChildViewWithObservedObject.swift
//  Example_StateObject_ObservedObject
//
//  Created by Eduardo Andrade on 16/12/25.
//

import SwiftUI

struct ChildViewWithObservedObject: View {
    // ❌ INCORRECTO: Creando instancia con @ObservedObject
    @ObservedObject var viewModel = ViewModel()

    var body: some View {
        VStack(spacing: 15) {
            Text("Vista Hija (BUG)")
                .font(.title2)
                .bold()
                .foregroundColor(.red)

            // Muestra el ID de la instancia
            VStack(alignment: .leading, spacing: 5) {
                Text("Instance ID:")
                    .font(.caption)
                    .foregroundColor(.secondary)
                Text(viewModel.objectId)
                    .font(.system(.body, design: .monospaced))
                    .padding(8)
                    .background(.red.opacity(0.1))
                    .cornerRadius(5)
            }

            Text("Counter: \(viewModel.counter)")
                .font(.title)

            Button("Incrementar Hijo") {
                viewModel.counter += 1
            }
            .buttonStyle(.bordered)

            // Explicación del problema
            Text("⚠️ Observa: Cuando presionas 'Actualizar Padre', el Instance ID cambia y el counter se resetea")
                .font(.caption)
                .foregroundColor(.red)
                .multilineTextAlignment(.center)
                .padding(.top, 10)
        }
        .padding()
        .background(.red.opacity(0.1))
        .cornerRadius(10)
    }
}

#Preview {
    ChildViewWithObservedObject()
}
