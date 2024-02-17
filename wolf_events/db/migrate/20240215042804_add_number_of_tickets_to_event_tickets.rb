class AddNumberOfTicketsToEventTickets < ActiveRecord::Migration[7.1]
  def change
    add_column :event_tickets, :number_of_tickets, :integer
  end
end
