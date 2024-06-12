<!-- Please go under edit and edit this file as needed for your project.  There is no separate documentation needed. -->
<p align="center">
<img src="Resources/BetterHelp_logo.jpeg" width="150"> 
</p>


# Project Name - BetterHelp
# Student Id - IT21001352
# Student Name - Madhubhashana K.S

#### 01. Brief Description of Project - 
"BetterHelp" is a mobile application that aims to serve as a centralized platform for connecting individuals with volunteer opportunities. Users can easily discover diverse volunteer opportunities, ranging from beach clean-ups, disaster relief efforts, animal shelter volunteering, food giveaways, and more. There are mainly two types of users. The first user group consists of organizers who will use the app to post volunteering events by providing a schedule, location, and other details. The other user group comprises volunteers who seek opportunities that align with their time, skills, and resources to make a positive impact. If they wish to participate in these events, they can confirm their participation through the application.
#### 02. Users of the System - 
Individuals who are interested in volunteering and organizations that are looking for volunteers.
#### 03. What is unique about your solution -

- The application provides a centralized platform for both organizers and volunteers to connect.
- The application allows organizers to post volunteering events by providing a schedule, location, and other details.
- Map integration to show the location of the volunteering events.

#### 04. Briefly document the functionality of the screens you have (Include screen shots of images)


##### Screen 1 - Login Screen
<img src="Resources/screen_login.png" width="250"> 

##### Screen 2 - Registration Screen
<img src="Resources/screen_registration.png" width="250">

##### Screen 3 - Home Screen (Map Discovery)
<img src="Resources/screen_home.png" width="250">

##### Screen 4 - Event Search Screen
<img src="Resources/screen_search.png" width="250">

##### Screen 5 - Event Details Screen
<img src="Resources/screen_event_details.png" width="250">

##### Screen 6 - Profile Screen
<img src="Resources/screen_profile.png" width="250">

#### Screen 7 - My Events Screen
<img src="Resources/screen_my_events.png" width="250">

##### Screen 8 - Create Event Screen
<img src="Resources/screen_create_event.png" width="250">
<img src="Resources/screen_create_event_2.png" width="250">

##### Screen 9 - Joined Events Screen
<img src="Resources/screen_joined_events.png" width="250">



#### 05. Give examples of best practices used when writing code
<!-- e.g The code below uses consistent naming conventions for variables, uses structures and constants where ever possible. (Elaborate a bit more on what you did) -->

The following code snippet demonstrates the use of best practices when writing code, such as consistent naming conventions, the use of structures, and constants where possible. The code snippet defines a Swift struct called Event that represents a volunteering event. The struct includes properties for the event's title, description, date, location, user ID, participants, duration, city, available slots, and image URL.

```swift
import Firebase
import FirebaseFirestore
import SwiftUI

struct Event: Identifiable, Decodable {
    @DocumentID var id: String?
    var title: String
    var description: String
    var date: Timestamp
    var location: GeoPoint
    var userId: String
    var participants: [String] // Array to store the user IDs of participants
    var duration: Int
    var city: String
    var availableSlots: Int
    var imageURL: String
    
    
    // Additional properties for managing event participation
    var isUserParticipant: Bool { 
        guard let currentUserID = Auth.auth().currentUser?.uid else {
            return false
        }
        return participants.contains(currentUserID)
    }
    
    // Additional methods for managing event participation
    mutating func addParticipant(userID: String) {
        participants.append(userID)
    }
    
    mutating func removeParticipant(userID: String) {
        participants.removeAll { $0 == userID }
    }
}
```

#### 06. UI Components used

The following components were used in the BetterHelp App:
 - Button
 - Text Field
 - Label
 - Image View
 - Map View
 - Table View
 - Navigation Bar
 - Tab Bar
 - Stack View
 - Collection View
 - Alert Controller

#### 07. Testing carried out

<!-- e.g. The following classes implemented unit testing for the ```Landmark struct``` and ```Location struct```. 

```
    struct TestLandMarks {
       let name: String
``` -->
Both unit testing and UI testing were carried out for the BetterHelp app. 

Unit Testing:
Following classes implemented unit testing which create event in firebase and delete it.
```swift
import XCTest
import Firebase

@testable import BetterHelp

final class BetterHelpTests: XCTestCase {
    func testEventService() throws {
        let event = Event(id: "1", title: "Test Event", description: "This is a test event", date: Timestamp(date: Date()), location: GeoPoint(latitude: 0, longitude: 0), userId: "1", participants: [], duration: 60, city: "Test City", availableSlots: 10, imageURL: "https://example.com/image.jpg")

        EventService.createEvent(event: event) { (error) in
            XCTAssertNil(error, "Error creating event")
        }

        EventService.fetchEvents { (events) in
            XCTAssertNotNil(events, "Events not fetched")
        }
        
        EventService.deleteEvent(event: event) { (error) in
            XCTAssertNil(error, "Error deleting event")
        }
        
    }
}
```

UI Testing:

Following code is UI testing the user follow of logging in, searching for an event, joining the event, and logging out.

```swift
import XCTest

final class BetterHelpUITests: XCTestCase {
 func testJoinEvent() throws {
        let app = XCUIApplication()
        app.launch()
      
        let emailTextField = app.textFields["Email"]
        XCTAssertTrue(emailTextField.exists)
        emailTextField.tap()
        emailTextField.typeText("test@gmail.com")

        let passwordTextField = app.secureTextFields["Password"]
        XCTAssertTrue(passwordTextField.exists)
        passwordTextField.tap()
        passwordTextField.typeText("123123")

        app.buttons["Sign In"].tap()

        let tabBar = app.tabBars["Tab Bar"]
        let searchButton = tabBar.buttons["Search"]
        let profileButton = tabBar.buttons["Profile"]
        
        searchButton.tap()
        app.collectionViews.buttons["Beach Cleanup"].tap()
        app.buttons["Join"].tap()


        tabBar.buttons["Profile"].tap()
        app.buttons["Log out"].tap()  
    }
}
```

#### 08. Documentation 

(a) Design Choices

The BetterHelp app was designed to be user-friendly and intuitive. The app features a clean and simple user interface that allows users to easily navigate through the app and access the features they need. The app uses a tab bar to provide quick access to the main sections of the app, such as the home screen, event search screen, and profile screen. The app also uses a navigation bar to allow users to navigate between screens within each section. The app features a map view on the home screen that displays the location of volunteering events near the user's current location. Users can tap on a pin on the map to view more details about the event, such as the event name, date, time, and location. The app also features a search screen that allows users to search for events based on event name, date, and location. Users can tap on an event in the search results to view more details about the event. The app also features a my events screen that displays a list of events that the user has joined up for. Users can tap on an event in the list to view more details about the event. The app also features a create event screen that allows organizers to create new volunteering events by providing a name, date, time, location, and other details.

(b) Implementation Decisions
For the development of the BetterHelp app, the following implementation decisions were made:
- Authentication: Firebase Authentication was used to authenticate users.

 <img src="Resources/firebaseAuth_icon.png" width="150">

- Database: Firebase Firestore was used to store app data, such as user profiles and event details. Because this application needs to store and retrieve data from a backend for multiple users, Firestore was the best choice.

 <img src="Resources/firestore_icon.png" width="150">

- Map Integration: MapKit framework was used to integrate the map view.



<!-- 
(c) Challenges -->

#### 09. Reflection
<!-- 
Challenges that you faced in doing the assingment (other than know technical issues of getting hold of a proper Mac machine).
How would have approached this Assignment differently -->

Main challenges faced during the development of the BetterHelp app were related to the integration of the map view and the implementation of the event creation feature. The map view integration was challenging due to the complexity of the MapKit framework. The event creation feature was challenging due to the need to store event data in a cloud database and retrieve it when needed. If I were to approach this assignment differently, I would have spent more time on the design phase to ensure that all features are well thought out and planned before starting the implementation phase.

  

