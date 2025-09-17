//
//  ContentView.swift
//  Pipeline
//
//  Created by baturay on 15.09.2025.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            MetalView()
                .border(Color.black, width: 2)
            Text("Hello, world!")
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
