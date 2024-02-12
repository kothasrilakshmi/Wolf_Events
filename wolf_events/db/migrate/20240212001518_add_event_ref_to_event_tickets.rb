class AddEventRefToEventTickets < ActiveRecord::Migration[7.1]
  def change
    add_foreign_key :event_tickets, :events, column: :event_id
  end
end
