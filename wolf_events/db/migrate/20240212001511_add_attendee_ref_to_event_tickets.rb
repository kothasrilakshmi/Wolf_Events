class AddAttendeeRefToEventTickets < ActiveRecord::Migration[7.1]
  def change
    add_foreign_key :event_tickets, :attendees, column: :attendee_id
  end
end
