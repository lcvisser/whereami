//
//  LocationHandler.swift
//  whereami
//
//  Created by Ludo Visser on 25/05/2025.
//

// References:
// - https://developer.apple.com/documentation/corelocation/supporting-live-updates-in-swiftui-and-mac-catalyst-apps
// - https://stackoverflow.com/questions/66527719/ios-swiftui-update-text-when-location-changes


import CoreLocation
import SwiftUI

class LocationHandler: NSObject, ObservableObject, CLLocationManagerDelegate {

    private let manager = CLLocationManager()
 
    @Published var lastLocation = CLLocation()
        
    override init() {
        print("LocationHandler::init()")
        super.init()
        self.manager.delegate = self
        self.manager.desiredAccuracy = kCLLocationAccuracyBest
        
        if self.manager.authorizationStatus == .notDetermined {
            self.manager.requestAlwaysAuthorization()
        }
        
        self.manager.startUpdatingLocation()
        self.manager.startUpdatingHeading()
    }
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        print("locationHandler::locationManager()")
        guard let location = locations.last else {
            return
        }
        print(location)
        lastLocation = location
    }
    
    func locationManager(_ manager: CLLocationManager, didFailWithError error: any Error) {
        print("failed to get update: \(error.localizedDescription)")
    }
}
