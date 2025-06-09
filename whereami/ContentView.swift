//
//  ContentView.swift
//  whereami
//
//  Created by Ludo Visser on 25/05/2025.
//

import SwiftUI
import CoreLocation


// Adapted from https://stackoverflow.com/a/27996515
extension CLLocationDegrees {
    var dms: (degrees: Int, minutes: Int, seconds: Int) {
        var s = Int(self * 3600)
        let d = s / 3600
        s = abs(s % 3600)
        return (d, s / 60, s % 60)
    }
}


// Adapted from https://stackoverflow.com/a/27996515
extension CLLocation {
    var latitude: String {
        let (degrees, minutes, seconds) = coordinate.latitude.dms
        return String(format: "%dº%d'%d\" %@", abs(degrees), minutes, seconds, degrees > 0 ? "N" : "S")
    }
    
    var longitude: String {
        let (degrees, minutes, seconds) = coordinate.longitude.dms
        return String(format: "%dº%d'%d\" %@", abs(degrees), minutes, seconds, degrees > 0 ? "E" : "W")
    }
}


struct ContentView: View {
    @ObservedObject var locationHandler = LocationHandler()
    
    var body: some View {        
        VStack {
            Text("Current position")
                .font(.title)
                .fontWeight(.bold)
            
            HStack {
                Text("Latitude:")
                Text("\(locationHandler.lastLocation.latitude)")
                    .fontWeight(.bold)
            }
            HStack {
                Text("Longitude:")
                Text("\(locationHandler.lastLocation.longitude)")
                    .fontWeight(.bold)
            }
            HStack {
                Text("Altitude:")
                Text("\(locationHandler.lastLocation.altitude) m")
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
