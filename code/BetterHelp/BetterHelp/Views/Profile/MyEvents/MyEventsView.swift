//
//  MyEventsView.swift
//  BetterHelp
//
//  Created by Sandaru Madhubhashana on 2024-06-08.
//

import SwiftUI

struct MyEventsView: View {
    @StateObject var eventViewModel = EventListViewModel()
    
    // TODO: filter out users events
    var body: some View {
        List(eventViewModel.events) { event in
            NavigationLink {
                EventDetailsView(event: event)
            } label: {
                EventRow()
            }
        }
           
        .toolbar {
            NavigationLink(destination: AddEventView()) {
                Label("Add Event", systemImage: "plus")
            }
        }.navigationTitle("My Events")
    }
}

#Preview {
    NavigationStack{
        MyEventsView()
    }
}


struct EventRow: View {
    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text("Event Title")
                    .font(.headline)
                Text("Event Description")
                    .font(.subheadline)
            }
        }
    }
}
