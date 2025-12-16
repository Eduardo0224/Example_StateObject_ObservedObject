//
//  ChildViewReceivingInstance.swift
//  Example_StateObject_ObservedObject
//
//  Created by Eduardo Andrade on 16/12/25.
//

import SwiftUI

// Hijo que recibe la instancia completa
struct ChildViewReceivingInstance: View {
    // ✅ CORRECTO: Usa @ObservedObject porque RECIBE la instancia
    @ObservedObject var viewModel: ViewModel

    var body: some View {
        VStack {
            Text("Hijo con @ObservedObject")
                .font(.subheadline)
                .bold()
            Text("Recibe instancia completa")
                .font(.caption)
            Text("Counter: \(viewModel.counter)")
            Text("ID: \(viewModel.objectId)")
                .font(.caption)
            Button("Incrementar") {
                viewModel.counter += 1
            }
            .buttonStyle(.bordered)
        }
        .padding()
        .background(.purple.opacity(0.1))
        .cornerRadius(10)
    }
}

#Preview {
    @Previewable @State var viewModel = ViewModel()
    ChildViewReceivingInstance(viewModel: viewModel)
}
