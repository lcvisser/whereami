//
//  ContentView.swift
//  whereami
//
//  Created by Ludo Visser on 25/05/2025.
//

import SwiftUI

struct ContentView: View {
    @ObservedObject var locationHandler = LocationHandler()
    
    var body: some View {        
        VStack {
            Text("Current position")
                .font(.title)
                .fontWeight(.bold)
            Divider()
            HStack {
                Text("Latitude:")
                Text("\(locationHandler.lastLocation.coordinate.latitude)")
                    .fontWeight(.bold)
            }
            HStack {
                Text("Longitude:")
                Text("\(locationHandler.lastLocation.coordinate.longitude)")
                    .fontWeight(.bold)
            }
            HStack {
                Text("Altitude:")
                Text("\(locationHandler.lastLocation.altitude)")
                    .fontWeight(.bold)
            }
            HStack {
                Text("Heading:")
                Text("\(locationHandler.lastLocation.course)")
                    .fontWeight(.bold)
            }
            HStack {
                Text("Speed:")
                Text("\(locationHandler.lastLocation.speed)")
                    .fontWeight(.bold)
            }
        }
    }
}

#Preview {
    ContentView()
}
