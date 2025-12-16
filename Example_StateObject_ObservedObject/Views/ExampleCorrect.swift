//
//  ExampleCorrect.swift
//  Example_StateObject_ObservedObject
//
//  Created by Eduardo Andrade on 16/12/25.
//

import SwiftUI

// MARK: - EJEMPLO 2: CORRECTO - Usando @StateObject para crear instancia

struct ExampleCorrect: View {

    var body: some View {
        NavigationStack {
            ParentViewCorrect()
                .navigationTitle("✅ Correcto")
        }
    }
}

struct ParentViewCorrect: View {
    @State private var parentCounter = 0

    var body: some View {
        ScrollView {
            VStack(spacing: 30) {
                // Sección del padre
                VStack(spacing: 10) {
                    Text("Vista Padre")
                        .font(.title2)
                        .bold()

                    Text("Counter: \(parentCounter)")
                        .font(.title)

                    Button("Actualizar Padre (esto causa re-render)") {
                        parentCounter += 1
                    }
                    .buttonStyle(.borderedProminent)
                }
                .padding()
                .background(.blue.opacity(0.1))
                .cornerRadius(10)

                Divider()

                // Vista hija CORRECTA
                ChildViewWithStateObject()
            }
            .padding()
        }
    }
}

#Preview {
    ExampleCorrect()
}
