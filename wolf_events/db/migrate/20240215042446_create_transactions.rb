class CreateTransactions < ActiveRecord::Migration[7.1]
  def change
    create_table :transactions do |t|
      t.references :attendee, null: false, foreign_key: true
      t.references :event, null: false, foreign_key: true
      t.integer :number_of_tickets
      t.decimal :total_price

      t.timestamps
    end
  end
end
