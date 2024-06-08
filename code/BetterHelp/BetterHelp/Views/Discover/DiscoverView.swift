//
//  DiscoverView.swift
//  BetterHelp
//
//  Created by Sandaru Madhubhashana on 2024-06-06.
//

import SwiftUI
import MapKit

struct DiscoverView: View {
    let manager = CLLocationManager()
    @State var cameraPosition: MapCameraPosition = .userLocation(fallback: .automatic)
 
    
    
//    @State private var region = MKCoordinateRegion(center: CLLocationCoordinate2D(latitude:  6.9040402, longitude:79.955239), span: MKCoordinateSpan(latitudeDelta: 100, longitudeDelta: 100))
//    
//    
//    var cityHallLocation = CLLocationCoordinate2D(latitude:  6.904040, longitude: 79.955239)
//    var publicLibraryLocation = CLLocationCoordinate2D(latitude: 37.778486, longitude: -122.415821)
//    var playgroundLocation = CLLocationCoordinate2D(latitude: 37.779379, longitude: -122.418433)
    

    var body: some View {
        Map(position: $cameraPosition) {
            UserAnnotation()
        }
        .mapControls{
            MapUserLocationButton()
        }
        .onAppear{
            manager.requestWhenInUseAuthorization()
        }
    }
    
}

#Preview {
    DiscoverView()
}
