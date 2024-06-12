//
//  AddEvent.swift
//  BetterHelp
//
//  Created by Sandaru Madhubhashana on 2024-06-06.
//

import FirebaseFirestore
import MapKit
import PhotosUI
import SwiftUI

struct AddEventView: View {
    @Environment(\.presentationMode) var presentationMode
    @EnvironmentObject var authService: AuthService
    
    
    @State private var title: String = ""
    @State private var description: String = ""
    @State private var eventDate: Date = Date()
    @State private var city: String = ""
    @State private var numberOfSlots: Int = 0
    @State private var duration: Int = 1
    
    @State private var eventImageItem: PhotosPickerItem?
    @State private var eventImage: Data?
    
    @State private var showAlert = false
    @State private var alertMessage = "Please fill in all required fields."
    
    let selectedCoordinates = CLLocationCoordinate2D(latitude: 25.865208, longitude: -80.121807)
    
    //Add camera bounds to fix inside srilanka
    
    // slide in card for the map
    
    var body: some View {
        Form {
            Section("Overview") {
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
            Section("Event Details") {
                
                DatePicker("Date", selection: $eventDate, in: Date()..., displayedComponents: .date)
                
                
                DatePicker("Start Time", selection: $eventDate, displayedComponents: .hourAndMinute)
                
                HStack {
                    Text("Duration:")
                    Spacer()
                    Stepper(value: $duration, in: 1...24) {
                        Text("\(duration) hour(s)")
                    }
                }
            }
            
            Section("Available Slots") {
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
            
            Section("Location") {
                TextField("City", text: $city)
                Map(interactionModes: MapInteractionModes()) {
                    Marker("Selected Location", coordinate: selectedCoordinates)
                }
                .frame(height: 200)
                .cornerRadius(8)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.gray, lineWidth: 1)
                )
            }
            Section("Image") {
                
                if let data = eventImage, let image = UIImage(data: data) {
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFit()
                        .frame(maxHeight: 300)
                    PhotosPicker(selection: $eventImageItem, matching: .images) {
                        Label("Change image", systemImage: "photo.on.rectangle.angled")
                    }
                } else {
                    PhotosPicker(selection: $eventImageItem, matching: .images) {
                        Label("Select a image", systemImage: "photo.on.rectangle.angled")
                    }
                }
            }
            .onChange(of: eventImageItem) {
                Task {
                    if let loaded = try? await eventImageItem?.loadTransferable(type: Data.self) {
                        eventImage = loaded
                    } else {
                        print("Failed")
                    }
                }
                
            }
            Button(action: {
                guard !title.isEmpty, !description.isEmpty, !city.isEmpty, numberOfSlots != 0,
                      let eventImage = eventImage
                else {
                    alertMessage = "Please fill in all required fields."
                    showAlert = true
                    return
                }
                
                print("Event added with title: \(title)")
                EventService.uploadImage(data: eventImage) { imageURLResult in
                    let imageURL = imageURLResult
                    EventService.createEvent(
                        event: Event(
                            title: title, description: description, date: Timestamp(date: eventDate),
                            location: GeoPoint(
                                latitude: selectedCoordinates.latitude,
                                longitude: selectedCoordinates.longitude
                            ),
                            userId: authService.currentUser?.id ?? "",
                            participants: [],
                            duration: duration, city: city, availableSlots: numberOfSlots, imageURL: imageURL)
                    ) { error in
                        if let error = error {
                            alertMessage = "Error adding event"
                            showAlert = true
                            print("Error adding event: \(error.localizedDescription)")
                        } else {
                            presentationMode.wrappedValue.dismiss()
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
                        message: Text(alertMessage),
                        dismissButton: .default(Text("OK"))
                      )
                    }
        }
        .navigationBarTitle("Add New Event", displayMode: .inline)
    }
}



#Preview{
    AddEventView().environmentObject(AuthService())
}
