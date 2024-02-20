class DropTransactionsTable < ActiveRecord::Migration[6.0]
  def up
    drop_table :transactions
  end

  def down
    create_table :transactions do |t|
      # Recreate the columns you had previously in the transactions table
      t.references :attendee, null: false, foreign_key: true
      t.references :event, null: false, foreign_key: true
      t.integer :number_of_tickets
      t.decimal :total_price
      t.timestamps
    end
  end
end
