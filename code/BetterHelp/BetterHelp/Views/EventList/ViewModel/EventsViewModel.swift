//
//  EventsViewModel.swift
//  BetterHelp
//
//  Created by Sandaru Madhubhashana on 2024-06-09.
//

import Foundation


class EventListViewModel: ObservableObject {
    @Published var events = [Event]()
    
    init() {
        fetchEvents()
    }
    
    func fetchEvents() {
        EventService.fetchEvents { events in
            self.events = events
        }
    }
}
