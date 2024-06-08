//
//  EventListView.swift
//  BetterHelp
//
//  Created by Sandaru Madhubhashana on 2024-06-09.
//

import SwiftUI

struct EventListView: View {
    @StateObject var eventViewModel = EventListViewModel()

    var body: some View {
        NavigationStack {
            List(eventViewModel.events) { event in
                EventRowView(event: event)
            }
            .navigationTitle("Events")
        }
    }
}

#Preview {
    EventListView()
}


struct EventRowView: View {
    let event: Event
    
    var body: some View {
        VStack(alignment: .leading) {
            Text(event.title)
                .font(.headline)
            Text(event.description)
                .font(.subheadline)
            Text("Date: \(event.date.dateValue())")
                .font(.caption)
            Text("Location: \(event.city)")
                .font(.caption)
        }
    }
}
