Please go under edit and edit this file as needed for your project.  There is no seperate documentation needed.

# Project Name - BetterHelp
# Student Id - IT21001352
# Student Name - Madhubhashana K.S

#### 01. Brief Description of Project - 
"BetterHelp" is a mobile application that aims to serve as a centralized platform for connecting individuals with volunteer opportunities. Users can easily discover diverse volunteer opportunities, ranging from beach clean-ups, disaster relief efforts, animal shelter volunteering, food giveaways, and more. There are mainly two types of users. The first user group consists of organizers who will use the app to post volunteering events by providing a schedule, location, and other details. The other user group comprises volunteers who seek opportunities that align with their time, skills, and resources to make a positive impact. If they wish to participate in these events, they can confirm their participation through the application.
#### 02. Users of the System - 
#### 03. What is unique about your solution -
#### 04. Briefly document the functionality of the screens you have (Include screen shots of images)
e.g. The first screen is used to capture a photo and it will be then processed for identifying the landmarks in the photo.

![Screen 1](Resources/screen01.png)  

#### 05. Give examples of best practices used when writing code
e.g The code below uses consistant naming conventions for variables, uses structures and constants where ever possible. (Elaborate a bit more on what you did)

```
  struct User {
    let firstName: String
    let lastName: String
    let age: Int
    let email: String?
    
    init(firstName: String, lastName: String, age: Int, email: String? = nil) {
        self.firstName = firstName
        self.lastName = lastName
        self.age = age
        self.email = email
    }
    
    func sendEmail(to recipient: String, subject: String, message: String) {
        guard let email = self.email else {
            print("Cannot send email. No email address on file.")
            return
        }
        
        // Code to send email goes here
        print("Sending email to \(recipient) from \(email) with subject: \(subject)")
        print("Message: \(message)")
    }
}
```

#### 06. UI Components used

e.g. The following components were used in the Landmark Identify App, UIButton, UIAlert, UIViewController, UINavigationController

#### 07. Testing carried out

e.g. The following classes implemented unit testing for the ```Landmark struct``` and ```Location struct```. 

```
    struct TestLandMarks {
       let name: String
```

#### 08. Documentation 

(a) Design Choices

(b) Implementation Decisions

(c) Challenges

#### 09. Reflection

Challenges that you faced in doing the assingment (other than know technical issues of getting hold of a proper Mac machine).
How would have approached this Assignment differently

  

