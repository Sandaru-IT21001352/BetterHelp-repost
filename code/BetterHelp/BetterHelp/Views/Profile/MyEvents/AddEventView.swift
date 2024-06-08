//
//  AddEvent.swift
//  BetterHelp
//
//  Created by Sandaru Madhubhashana on 2024-06-06.
//

import FirebaseFirestore
import MapKit
import SwiftUI

struct AddEventView: View {
  @State private var title: String = ""
  @State private var description: String = ""
  @State private var eventDate: Date = Date()
  @State private var city: String = ""
  @State private var numberOfSlots: Int = 0
  @State private var duration: Int = 1
  @State private var showAlert = false
  let selectedCoordinates = CLLocationCoordinate2D(latitude: 25.865208, longitude: -80.121807)

  //Add camera bounds to fix inside srilanka

  var body: some View {
    NavigationView {
      Form {

        Section(header: Text("Overview")) {
          TextField("Event Title", text: $title)

          VStack(alignment: .leading) {
            Text("Description")
              .font(.footnote)
            TextEditor(text: $description)
              .frame(height: 100)
              .cornerRadius(8)
              .overlay(
                RoundedRectangle(cornerRadius: 8)
                  .stroke(Color.gray, lineWidth: 1)
              )
          }
        }
        Section(header: Text("Event Details")) {

          DatePicker("Date", selection: $eventDate, displayedComponents: .date)
        //TODO add start time
          HStack {
            Text("Duration (hours):")
            Spacer()
            Stepper(value: $duration, in: 1...24) {
              Text("\(duration) hour(s)")
            }
          }
        }

        Section(header: Text("Available Slots")) {
          HStack {
            Stepper(value: $numberOfSlots, in: 0...10) {
              Text("Slots: \(numberOfSlots)")
                .font(.headline)
            }
            .labelsHidden()

            Spacer()

            TextField("Number of slots", value: $numberOfSlots, formatter: NumberFormatter())
              .multilineTextAlignment(.trailing)
              .keyboardType(.numberPad)
              .textFieldStyle(RoundedBorderTextFieldStyle())
              .frame(width: 60)
          }
        }

        Section(header: Text("Location")) {
          TextField("City", text: $city)
          Map(interactionModes: MapInteractionModes()) {
            Marker("Coffee Shop", coordinate: selectedCoordinates)
          }
          .frame(height: 200)
          .cornerRadius(8)
          .overlay(
            RoundedRectangle(cornerRadius: 8)
              .stroke(Color.gray, lineWidth: 1)
          )
        }

        Section {
          Button(action: {
            if title.isEmpty || description.isEmpty || city.isEmpty || numberOfSlots == 0 {
              showAlert = true
            } else {
              // Add event functionality
              print("Event added with title: \(title)")
              EventService.createEvent(
                event: Event(
                  title: title, description: description, date: Timestamp(date: eventDate),
                  location: GeoPoint(
                    latitude: selectedCoordinates.latitude,
                    longitude: selectedCoordinates.longitude
                  ),
                  userId: "123",
                  participants: [],
                  duration: duration, city: city, availableSlots: numberOfSlots)
              ) { error in
                if let error = error {
                  print("Error adding event: \(error.localizedDescription)")
                } else {
                  print("Event added successfully")
                }
              }
            }
          }) {
            Text("Add Event")
              .frame(maxWidth: .infinity, alignment: .center)
            //              .padding()
            //              .background(Color.blue)
            //              .foregroundColor(.white)
            //              .cornerRadius(8)
          }
          .alert(isPresented: $showAlert) {
            Alert(
              title: Text("Missing Information"),
              message: Text("Please fill in all required fields."),
              dismissButton: .default(Text("OK"))
            )
          }
        }
      }
      .navigationBarTitle("Add New Event", displayMode: .inline)
    }
  }
}

#Preview{
  AddEventView()
}
