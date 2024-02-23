# WolfEvents: Event Management System

WolfEvents is an event management system developed for NCSU as part of the CSC517 Project2 assignment. This Ruby on Rails application is built to make managing events, buying tickets, and writing reviews easy for attendees, while also giving administrators full control over events and user management. It supports functionalities for various roles including Admins, Attendees, and encompasses entities like Rooms, Events, Event Tickets, and Reviews.

The application is deployed on VCL- http://152.7.179.1:8080/

## Features

### Admin
#### Admin credentials <br>

Mail: admin@gmail.com <br>
Password: admin@123

1. Log in with a username and password: Click on the "Log in" option on the home page and fill in the admin username and password mentioned above.
2. Edit her/his own profile - Click on view your profile on the home page and then click on the "Edit" option to update address, mobile number, or credit card info.
3. View all the events that are available on the system. - Click on view all events on the homepage to check all the events (All events and upcoming events)
    ![Local Image](wolf_events/img/events.jpeg)
5. List events by a specific category, date, price, and event name. – Click on view all events and filter the events based on your choice of price, category, date.
6. View all the attendees signed up on the event management system - Click on view all attendees to see the list of attendees signed up for the event management system.
7. Create/view/edit/delete attendees – To view: click on the "View all attendees" option on the admin's home page, to create: click the "New Attendee" button and fill in the details of the attendees. To view: go to the attendee you want to view and click on "Show this attendee" button and to delete: go to the attendee by opening the attendee and clicking on "Destroy" button.
8. Create/view/edit/delete events - Click on the "View all events" option on the admin's home page, to create: click the "New Event" button and fill in the details of the event along with price and location. To view: go to the event you want to view and click on the "Show this event" button and to delete: the event by opening the event and clicking on the "Destroy" button.
9. Create/view/edit/delete tickets - Click on the "View all booked tickets" option on the admin's home page, to create: click the "New event ticket" button and choose the event that you want to book the ticket for and book the ticket. To view: go to the event ticket you want to view and click on "Show this event ticket" button and to delete the event by opening the event and clicking on "Cancel" button.
10. Create/view/edit/delete reviews - Click on the "View all reviews" option on the admin's home page, to create: click the "New Review" button and fill the details of the event along with Rating and Feedback. To view: go to the review you want to view and click on the "Show this review" button and delete the review by opening the event and clicking on the "Destroy this review" button.
11. Create/view/edit/delete rooms - Click on the "View all rooms" option on the admin's home page, to create: click the "New Room" button and fill in the details of the event along with location and capacity. To view: go to the room you want to view and click on "Show this room" button and delete the room by opening the room and clicking on "Destroy this room" button.
12. Search for room availability– While creating a new event click on the button “Find Available Rooms” after selecting the date, start time and end time. Available rooms in that time frame will be displayed. Select the room you want to reserve for that event.
13. Book ticket – Admin can book a ticket for an event like an attendee by clicking on view all events , and select any event from upcoming events and purchase tickets for him or other attendees.



### Attendee

1. Sign up for a new account: Click on the "Sign up" option on the home page and fill in the required details.
-> Phone number format would be like (Ex: 9876543210)
-> Credit card info format would be like (Ex: 1234567890129876) 
2. Log in with an email and password: Click on the "Log in" option on the home page and fill in your Email and password.
3. Edit his/her own profile: Click on the “View your profile” link and click on "Edit" option, make the appropriate changes and click on “Update attendee” button
4. Delete his/her own account: Click on the “View your profile” link and click on "Edit" option, and then click on "Destroy".
5. View all the upcoming events that are available: Click on the "View all events" option on the user's home page.
7. Buy a ticket for a specific event: Click on the "view all events" option on the user's home page, select the event you want to attend, and click on "show this event" and click on Book tickets link and fill all the required details and click on “Purchase Tickets”
8. Check their own event booking history: Click on “View my booking history”
9. Write reviews of the events that they attended : Click on “My Reviews” option on the home page, click on “New review” option, fill in the review details and click on “Create review”
10. Edit the review: Click on “My Reviews” option on the home page, click on “Show this review” option, click on “Edit this review”, update the review details and click on “update review”
11. List reviews: Click on “My Reviews” option on the home page, search the reviews using either corresponding attendee email or event name or both.
12. Cancel Ticket: Click on the “View my booking history”, click on “show this event ticket”, and click on “Cancel ticket”

### Event
Event has the attributes Date, Start time, End time, Name, Category, Ticket price, Event capacity.You can only book the rooms which have capacity greater than the event size.
Attendees can view only upcoming events and if the tickets are still available.




### Event Ticket
Event tickets can be booked by anyone and for anyone who signed up on WolfEvents.
Event ticket has the attributes Booked By (Attendee), Booked For (Attendee), Room, Number of tickets and confirmation number.

### Room
Room has the attributes location and capacity.
Each room can have only one event in a particular time frame.

### Miscellaneous
1. All the date and times are stored in utc time zone in the database as per the ruby defaults 
And the comparison is done with your system time 
Therefore there may be a difference of few hours in showing up the upcoming events and for giving reviews for the compeleted events.
2. While creating or editing a new event only date start time and end time fields can only be entered above the find available rooms button the date start time and end time fields below are readonly




## Installation

1. Clone the repository: git clone https://github.ncsu.edu/skotha2/WolfEvents.git
2. Navigate to the project directory: cd WolfEvents
3. Install dependencies: bundle install
4. Create and setup the database: rails db:create db:migrate db:seed
5. Start the server: rails server
6. Access the application in your browser at http://localhost:3000

### Testing

To run rspec test case for controller and model (we have implemented for Sessions controller and Attendee model) <br>
run 'rails test test/models/attendee_test.rb' (to run test file for Attendee model) <br>
run 'rails test test/controllers\sessions_controller_test.rb' (to run test file for Sessions Controller). <br>


## Contributors
Sree Tulasi Shevva - sshevva@ncsu.edu <br>
Deepika Chowdary Patibandla- dpatibha2@ncsu.edu <br>
Sri Lakshmi Kotha- skotha2@ncsu.edu <br>

Please contact any of us regarding the WolfEvents project.










