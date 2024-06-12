//
//  MyEventsView.swift
//  BetterHelp
//
//  Created by Sandaru Madhubhashana on 2024-06-08.
//

import SwiftUI
import Kingfisher

struct MyEventsView: View {
    @StateObject var eventViewModel = EventListViewModel()
    
    // TODO: filter out users events
    var body: some View {
        List(eventViewModel.events) { event in
            NavigationLink {
                EventDetailsView(event: event)
            } label: {
                EventRow(event: event)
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
    let event: Event
    var body: some View {
        HStack {       
            KFImage(URL(string: event.imageURL)!)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 100)
                .cornerRadius(10)
            VStack(alignment: .leading) {
                Text(event.title)
                    .font(.headline)
                Text(event.city)
                    .font(.subheadline)
            }
        }
    }
}
