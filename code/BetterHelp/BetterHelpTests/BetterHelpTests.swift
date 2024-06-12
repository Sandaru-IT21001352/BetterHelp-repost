//
//  BetterHelpTests.swift
//  BetterHelpTests
//
//  Created by Sandaru Madhubhashana on 2024-06-05.
//

import XCTest
import Firebase

@testable import BetterHelp

final class BetterHelpTests: XCTestCase {

//    override func setUpWithError() throws {
//        // Put setup code here. This method is called before the invocation of each test method in the class.
//    }
//
//    override func tearDownWithError() throws {
//        // Put teardown code here. This method is called after the invocation of each test method in the class.
//    }
//
//    func testExample() throws {
//        // This is an example of a functional test case.
//        // Use XCTAssert and related functions to verify your tests produce the correct results.
//        // Any test you write for XCTest can be annotated as throws and async.
//        // Mark your test throws to produce an unexpected failure when your test encounters an uncaught error.
//        // Mark your test async to allow awaiting for asynchronous code to complete. Check the results with assertions afterwards.
//
//
//    }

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
//
//    func testPerformanceExample() throws {
//        // This is an example of a performance test case.
//        self.measure {
//            // Put the code you want to measure the time of here.
//        }
//    }

}
