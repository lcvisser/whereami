//
//  ContentView.swift
//  whereami
//
//  Created by Ludo Visser on 25/05/2025.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Text("Current position")
                .font(.title)
                .fontWeight(.bold)
            Divider()
            HStack {
                Text("Latitude:")
                Text("52 N")
                    .fontWeight(.bold)
            }
            HStack {
                Text("Longitude:")
                Text("4 E")
                    .fontWeight(.bold)
            }
            HStack {
                Text("Altitude")
                Text("42 m")
                    .fontWeight(.bold)
            }
            HStack {
                Text("Heading:")
                Text("NE")
                    .fontWeight(.bold)
            }
            HStack {
                Text("Speed:")
                Text("5 m/s")
                    .fontWeight(.bold)
            }
        }
    }
}

#Preview {
    ContentView()
}
