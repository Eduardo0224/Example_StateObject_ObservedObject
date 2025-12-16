//
//  ChildViewWithStateObject.swift
//  Example_StateObject_ObservedObject
//
//  Created by Eduardo Andrade on 16/12/25.
//

import SwiftUI

struct ChildViewWithStateObject: View {
    // ✅ CORRECTO: Creando instancia con @StateObject
    @StateObject var viewModel = ViewModel()

    var body: some View {
        VStack(spacing: 15) {
            Text("Vista Hija (Correcto)")
                .font(.title2)
                .bold()
                .foregroundColor(.green)

            // Muestra el ID de la instancia
            VStack(alignment: .leading, spacing: 5) {
                Text("Instance ID:")
                    .font(.caption)
                    .foregroundColor(.secondary)
                Text(viewModel.objectId)
                    .font(.system(.body, design: .monospaced))
                    .padding(8)
                    .background(.green.opacity(0.1))
                    .cornerRadius(5)
            }

            Text("Counter: \(viewModel.counter)")
                .font(.title)

            Button("Incrementar Hijo") {
                viewModel.counter += 1
            }
            .buttonStyle(.bordered)

            // Explicación del comportamiento correcto
            Text("✅ Observa: Cuando presionas 'Actualizar Padre', el Instance ID permanece igual y el counter se mantiene")
                .font(.caption)
                .foregroundColor(.green)
                .multilineTextAlignment(.center)
                .padding(.top, 10)
        }
        .padding()
        .background(.green.opacity(0.1))
        .cornerRadius(10)
    }
}

#Preview {
    ChildViewWithStateObject()
}
