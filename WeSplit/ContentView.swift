//
//  ContentView.swift
//  WeSplit
//
//  Created by Elif Ertuğrul on 5.08.2025.
//

import SwiftUI

struct ContentView: View {
    @State private var tapCount: Int = 0
    @State private var name = ""
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("entre votre nom: ", text: $name)
                    // $ makes a binding of the var name
                    Text("vous vous appellez \(name)")
                }
                Text("tu vais très bien")
                Text("tu vais très bien")
                Text("tu vais très bien")
                Text("tu vais très bien")
                
            }
            .navigationTitle("elf")
        }
        
        Button("tap count: \(tapCount)") {
            tapCount += 1
        }
    }
}

#Preview {
    ContentView()
}
