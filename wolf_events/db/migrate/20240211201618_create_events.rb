class CreateEvents < ActiveRecord::Migration[7.1]
  def change
    create_table :events do |t|
      t.string :name
      t.integer :room_id
      t.string :category
      t.datetime :date
      t.datetime :start_time
      t.datetime :end_time
      t.decimal :ticket_price
      t.integer :seats_left

      t.timestamps
    end
  end
end
