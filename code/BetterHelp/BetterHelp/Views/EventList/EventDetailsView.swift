//
//  EventDetailsView.swift
//  BetterHelp
//
//  Created by Sandaru Madhubhashana on 2024-06-08.
//

import Kingfisher
import MapKit
import SwiftUI

struct EventDetailsView: View {
    let event: Event
    @StateObject var eventViewModel = EventListViewModel()

    
    var body: some View {
        ScrollView {
            KFImage(URL(string: event.imageURL)!)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .font(.headline)
            
            VStack(alignment: .leading, spacing: 16) {
                Text(event.title)
                    .font(.title)
                    .fontWeight(.bold)
                
                Divider()
                
                //       HStack{
                Group {
                    HStack {
                        Image(systemName: "calendar")
                        Text("Date:")
                            .fontWeight(.bold)
                        Text(dateString(from: event.date.dateValue()))
                        
                    }
                    
                    HStack {
                        Image(systemName: "clock")
                        Text("Start Time:")
                            .fontWeight(.bold)
                        Text(timeString(from: event.date.dateValue()))
                        
                    }
                    
                    HStack {
                        Image(systemName: "location")
                        Text("Location:")
                            .fontWeight(.bold)
                        Text(event.city)
                        
                    }
                    HStack {
                        Image(systemName: "person.3")
                        Text("Participants:")
                            .fontWeight(.bold)
                        Text("\(event.participants.count + 1)")
                    }
                    
                    HStack {
                        Image(systemName: "person.3.fill")
                        Text("Max Participants:")
                            .fontWeight(.bold)
                        Text("\(event.availableSlots)")
                    }
                    
                    HStack {
                        Image(systemName: "clock")
                        Text("Duration:")
                            .fontWeight(.bold)
                        Text("\(event.duration) hrs")
                    }
                    
                    
                }
                //        }
                
                Divider()
                
                Text(event.description)
                    .foregroundStyle(.secondary)
                    .font(.subheadline)
                
                Divider()
                
                Map(
//                    interactionModes: MapInteractionModes()
                    
                ) {
                    Marker(
                        event.title,
                        coordinate: CLLocationCoordinate2D(
                            latitude: event.location.latitude, longitude: event.location.longitude))
                }
                .frame(height: 200)
                .cornerRadius(8)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.gray, lineWidth: 1)
                )
                
                Button(action: {
                    EventService.joinEvent(event: event, completion: {_ in 
                        eventViewModel.fetchEvents()
                        print("Event joined")
                    }) 
                }) {
                    Label("Join Event", systemImage: "person.crop.circle.badge.plus")
                        .font(.headline)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.accentColor)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
            }
            .padding()
        }
        .navigationTitle(event.title)
        .navigationBarTitleDisplayMode(.inline)
    }
    
    func dateString(from date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .none
        return formatter.string(from: date)
    }
    
    func timeString(from date: Date) -> String {
        let formatter = DateFormatter()
        formatter.timeStyle = .medium
        formatter.dateStyle = .none
        return formatter.string(from: date)
    }
}

#Preview{
    EventDetailsView(event: EventListViewModel().events[0])
}

/*
 Button(action: {
 // Open the event location in maps
 if let url = URL(string: "http://maps.apple.com/?q=\(event.city)") {
 UIApplication.shared.open(url)
 }
 }) {
 Label("Open in Maps", systemImage: "map")
 }
 */
