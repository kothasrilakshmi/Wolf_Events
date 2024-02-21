class AddTransactionIdToEventTickets < ActiveRecord::Migration[7.1]
  def change
    add_column :event_tickets, :transaction_id, :integer
    add_index :event_tickets, :transaction_id
  end
end
