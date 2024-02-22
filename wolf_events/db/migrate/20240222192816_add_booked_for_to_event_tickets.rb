class AddBookedForToEventTickets < ActiveRecord::Migration[7.1]
  def change
    add_column :event_tickets, :booked_for, :integer
  end
end
