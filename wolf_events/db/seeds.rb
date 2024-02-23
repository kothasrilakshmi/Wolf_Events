# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
# Seed data for Attendees

Attendee.destroy_all
EventTicket.destroy_all
Event.destroy_all
Review.destroy_all
Room.destroy_all

Attendee.create!(
  email: "admin@gmail.com",
  password_digest: BCrypt::Password.create('admin@123'),
  name: "Admin",
  phone: "1234567890",
  address: "123 Admin St, Admin City",
  credit_card_info: "1234567890123456"
)

Attendee.create([
  { email: 'john.doe@example.com',
   password_digest: BCrypt::Password.create('john123'),
    name: 'John Doe',
     phone: '1234567890',
      address: '123 Maple Street, Somewhere, ST, 12345', 
      credit_card_info: '1234567890123456' },
  { email: 'jane.smith@example.com', password_digest: BCrypt::Password.create('jane456'), name: 'Jane Smith', phone: '098-765-4321', address: '456 Oak Avenue, Anytown, AT, 67890', credit_card_info: '6543-2109-8765-4321' }
])

# # Seed data for Event Tickets
# EventTicket.create([
#   { attendee_id: 1, event_id: 1, room_id: 1, confirmation_number: 'ABC123' },
#   { attendee_id: 2, event_id: 2, room_id: 2, confirmation_number: 'XYZ789' }
# ])

# # Seed data for Events
# [
#   { name: 'Music Concert', room_id: 1, category: 'Concert', date: DateTime.new(2024, 3, 15), start_time: DateTime.new(2024, 3, 15, 19, 0, 0), end_time: DateTime.new(2024, 3, 15, 22, 0, 0), ticket_price: 50.00, seats_left: 200 },
#   { name: 'Art Exhibition', room_id: 2, category: 'Exhibition', date: DateTime.new(2024, 4, 10), start_time: DateTime.new(2024, 4, 10, 10, 0, 0), end_time: DateTime.new(2024, 4, 10, 18, 0, 0), ticket_price: 30.00, seats_left: 100 }
# ].each do |event_attrs|
#   Event.find_or_create_by(name: event_attrs[:name]) do |event|
#     event.assign_attributes(event_attrs)
#   end
# end

# # Seed data for Rooms
# Room.create([
#   { location: 'Main Hall', capacity: 500 },
#   { location: 'Conference Room A', capacity: 100 }
# ])

# # Seed data for Reviews
# Review.create([
#   { attendee_id: 1, event_id: 1, rating: 4, feedback: 'Great concert, loved the music!' },
#   { attendee_id: 2, event_id: 2, rating: 5, feedback: 'Amazing exhibition, very inspiring!' }
# ])
