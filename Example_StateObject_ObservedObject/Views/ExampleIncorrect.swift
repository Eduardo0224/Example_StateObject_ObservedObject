//
//  ExampleIncorrect.swift
//  Example_StateObject_ObservedObject
//
//  Created by Eduardo Andrade on 16/12/25.
//

import SwiftUI

// MARK: - EJEMPLO 1: INCORRECTO - Usando @ObservedObject para crear instancia

struct ExampleIncorrect: View {

    var body: some View {
        NavigationStack {
            ParentViewIncorrect()
                .navigationTitle("❌ Incorrecto")
        }
    }
}

struct ParentViewIncorrect: View {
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

                // Vista hija con el BUG
                ChildViewWithObservedObject()
            }
            .padding()
        }
    }
}

#Preview {
    ExampleIncorrect()
}
