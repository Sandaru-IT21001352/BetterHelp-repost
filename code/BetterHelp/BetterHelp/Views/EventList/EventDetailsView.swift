//
//  EventDetailsView.swift
//  BetterHelp
//
//  Created by Sandaru Madhubhashana on 2024-06-08.
//

import SwiftUI
import Kingfisher

struct EventDetailsView: View {
    let event: Event
    var body: some View {
        ScrollView {
            KFImage(URL(string: event.imageURL)!)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: .infinity)
                .font(.headline)
            VStack {
                Text(event.title)
                    .font(/*@START_MENU_TOKEN@*/.title/*@END_MENU_TOKEN@*/)
                    .fontWeight(.bold)
                Divider()
                
                Text("Date: \(event.date.dateValue())")
                    .foregroundStyle(.secondary)
                    .font(.caption)
                
                Divider()
                
                Text(event.description)
                    .foregroundStyle(.secondary)
                    .font(.subheadline)
                
                Divider()
                
                Text("Location: \(event.city)")
                    .foregroundStyle(.secondary)
                    .font(.caption)
            }.padding()
        }
        .navigationTitle(event.title)
        .navigationBarTitleDisplayMode(.inline)
           
    }
}

#Preview {
    EventDetailsView(event: EventListViewModel().events[0])
}
