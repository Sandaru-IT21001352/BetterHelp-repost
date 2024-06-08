//
//  EventService.swift
//  BetterHelp
//
//  Created by Sandaru Madhubhashana on 2024-06-08.
//

import Firebase

struct EventService {

  // MARK: - Fetch Events

  static func fetchEvents(completion: @escaping ([Event]) -> Void) {
    let db = Firestore.firestore()
    db.collection("events").getDocuments { (snapshot, error) in
      if let error = error {
        print("Error fetching events: \(error.localizedDescription)")
        return
      }
      guard let documents = snapshot?.documents else {
        print("No events found.")
        return
      }
      let events = documents.map { (queryDocumentSnapshot) -> Event in
        let data = queryDocumentSnapshot.data()
        let id = queryDocumentSnapshot.documentID
        let title = data["title"] as? String ?? ""
        let description = data["description"] as? String ?? ""
        let date = data["date"] as? Timestamp ?? Timestamp()
        let location = data["location"] as? GeoPoint ?? GeoPoint(latitude: 0, longitude: 0)
        let userId = data["userId"] as? String ?? ""
        let participants = data["participants"] as? [String] ?? []
        let availableSlots = data["availableSlots"] as? Int ?? 0
        let duration = data["duration"] as? Int ?? 0
        let city = data["city"] as? String ?? ""

        return Event(
          id: id, title: title, description: description, date: date, location: location,
          userId: userId, participants: participants, duration: duration, city: city,availableSlots: availableSlots)
      }
      completion(events)
    }
  }

  // MARK: - Create Event
  static func createEvent(event: Event, completion: @escaping (Error?) -> Void) {
    let db = Firestore.firestore()
    var ref: DocumentReference? = nil
    ref = db.collection("events").addDocument(data: [
      "title": event.title,
      "description": event.description,
      "date": event.date,
      "location": event.location,
      "userId": event.userId,
      "participants": event.participants,
      "availableSlots": event.availableSlots,
      "duration": event.duration,
    ]) { error in
      if let error = error {
        print("Error adding document: \(error.localizedDescription)")
      } else {
        print("Document added with ID: \(ref!.documentID)")
      }
      completion(error)
    }
  }

  // MARK: - Update Event

  static func updateEvent(event: Event, completion: @escaping (Error?) -> Void) {
    let db = Firestore.firestore()
    db.collection("events").document(event.id!).updateData([
      "title": event.title,
      "description": event.description,
      "date": event.date,
      "location": event.location,
      "userId": event.userId,
      "participants": event.participants,
      "availableSlots": event.availableSlots,
    ]) { error in
      if let error = error {
        print("Error updating document: \(error.localizedDescription)")
      } else {
        print("Document successfully updated")
      }
      completion(error)
    }
  }
}
