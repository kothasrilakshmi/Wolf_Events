class AddEventTicketRefToTransactions < ActiveRecord::Migration[7.1]
  def change
    add_reference :transactions, :event_ticket, null: false, foreign_key: true
  end
end
