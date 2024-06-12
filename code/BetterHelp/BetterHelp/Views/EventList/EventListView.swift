//
//  EventListView.swift
//  BetterHelp
//
//  Created by Sandaru Madhubhashana on 2024-06-09.
//

import SwiftUI
import Kingfisher

struct EventListView: View {
    @StateObject var eventViewModel = EventListViewModel()
    
    var body: some View {
        NavigationStack {
            List(eventViewModel.events) { event in
                NavigationLink {
                    EventDetailsView(event: event)
                } label: {
                    EventRowView(event: event)
                }
            }
            .navigationTitle("Events")
        }
    }
}

#Preview {
    EventListView()
}

import Kingfisher

struct EventRowView: View {
    let event: Event
    
    var body: some View {
//        VStack(alignment: .leading) {
//            Text(event.title)
//                .font(.headline)
////            Text(event.description)
////                .font(.subheadline)
////            Text("Date: \(event.date.dateValue())")
////                .font(.caption)
////            Text("Location: \(event.city)")
////                .font(.caption)
//            KFImage(URL(string: event.imageURL)!)
//                .resizable()
//                .scaledToFit()
//            
//        }
        VStack(alignment: .leading){
            KFImage(URL(string: event.imageURL)!)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(maxHeight: 350)
                .cornerRadius(10)
            Text(event.title)
                .foregroundStyle(.primary)
                .font(.headline)
        }
        .padding(.leading, 15)
    }
}
