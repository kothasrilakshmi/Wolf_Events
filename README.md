# WolfEvents: Event Management System

WolfEvents is an event management system developed for NCSU as part of the CSC517 Project2 assignment. This Ruby on Rails application is built to make managing events, buying tickets, and writing reviews easy for attendees, while also giving administrators full control over events and user management. It supports functionalities for various roles including Admins, Attendees, and encompasses entities like Rooms, Events, Event Tickets, and Reviews.

The application is deployed on VCL- http://152.7.179.1:8080/

## Features

### Admin
#### Admin credentials <br>

Mail: admin@gmail.com <br>
Password: admin@123

1. Log in with a username and password: Click on the "Log in" option on the home page and fill in admin username and password mentioned above.  
2. Edit her/his own profile - should not be able to update ID, email, and password. Click on view your profile on the home page and then click on the "Edit" option to update address, mobile number and credit card info.  
3. View all the events that are available on the system. - Click on view all events to check all the events.
4. List events by a specific category, date, price, and event name.
5. View all the attendees signed up on the event management system - Click on view all attendees to see who signed up.
6. Create/view/edit/delete attendees - Click on the "View all attendees" option on the admin's home page, to create: click "New Attendee" button and fill the details of attendee. To view: go to the attendee you want to view and click on "Show this attendee" button and to delete the attendee by opening the attendee and clicking on "Destroy" button.
7. Create/view/edit/delete events - Click on the "View all events" option on the admin's home page, to create: click "New Event" button and fill the details of event along with price and location. To view: go to the event you want to view and click on "Show this event" button and to delete the event by opening the event and clicking on "Destroy" button.
8. Create/view/edit/delete rooms - Click on the "View all rooms" option on the admin's home page, to create: click "New Room" button and fill the details of event along with capacity. To view: go to the room you want to view and click on "Show this room" button and to delete the room by opening the room and clicking on "Destroy" button.

![Local Image](wolf_events/img/admin_home.jpeg)

### Attendee

1. Sign up for a new account: Click on the "Sign up" option on the home page and fill in the required details.
2. Log in with username and password: Click on the "Log in" option on the home page and fill in your mail and password.
3. Edit his/her own profile: Click on the "Edit" option on the user's home page
4. Delete his/her own account: Click on the "Edit Profile" option on the user's home page and then click on "Destroy".
5. View all the upcoming events that are available: Click on the "View all events" option on the user's home page.
6. Buy a ticket for specific event: Click on the "view all events" option on the user's home page, select the event you want to attend, and click on "show this event" and click on Book ticket link.

## Events

![Local Image](wolf_events/img/events.jpeg)

## Installation

1. Clone the repository: git clone https://github.ncsu.edu/skotha2/WolfEvents.git
2. Navigate to the project directory: cd WolfEvents
3. Install dependencies: bundle install
4. Create and setup the database: rails db:create db:migrate db:seed
5. Start the server: rails server
6. Access the application in your browser at http://localhost:3000







