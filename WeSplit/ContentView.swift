//
//  ContentView.swift
//  WeSplit
//
//  Created by Elif Ertuğrul on 5.08.2025.
//

import SwiftUI

struct ContentView: View {
    let students = ["mehmet", "berfin", "duru"]
    @State private var tapCount: Int = 0
    @State private var name = ""
    @State private var selectedStudent = "mehmet"
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("entre votre nom: ", text: $name)
                    // $ makes a binding of the name
                    Text("vous vous appellez \(name)")
                }
                Section {
                    Picker("Select your student", selection: $selectedStudent) {
                        ForEach(students, id: \.self) {
                            Text($0)
                        }
                    }
                }
            }
            .navigationTitle("Select a student")
        }
        
        Button("tap count: \(tapCount)") {
            tapCount += 1
        }
    }
}

#Preview {
    ContentView()
}
