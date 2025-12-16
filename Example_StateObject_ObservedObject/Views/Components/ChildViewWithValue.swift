//
//  ChildViewWithValue.swift
//  Example_StateObject_ObservedObject
//
//  Created by Eduardo Andrade on 16/12/25.
//

import SwiftUI

// Hijo que recibe un valor simple (solo lectura)
struct ChildViewWithValue: View {
    let counter: Int

    var body: some View {
        VStack {
            Text("Hijo con valor simple")
                .font(.subheadline)
                .bold()
            Text("Counter (read-only): \(counter)")
        }
        .padding()
        .background(.orange.opacity(0.1))
        .cornerRadius(10)
    }
}

#Preview {
    ChildViewWithValue(counter: 0)
}
