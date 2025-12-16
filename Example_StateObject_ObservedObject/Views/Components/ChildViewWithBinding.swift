//
//  ChildViewWithBinding.swift
//  Example_StateObject_ObservedObject
//
//  Created by Eduardo Andrade on 16/12/25.
//

import SwiftUI

// Hijo que recibe un Binding
struct ChildViewWithBinding: View {
    @Binding var counter: Int

    var body: some View {
        VStack {
            Text("Hijo con @Binding")
                .font(.subheadline)
                .bold()
            Text("Counter: \(counter)")
            Button("Incrementar") {
                counter += 1
            }
            .buttonStyle(.bordered)
        }
        .padding()
        .background(.blue.opacity(0.1))
        .cornerRadius(10)
    }
}

#Preview {
    @Previewable @State var counter: Int = 0
    ChildViewWithBinding(counter: $counter)
}
