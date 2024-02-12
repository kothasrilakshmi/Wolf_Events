class AddRoomRefToEvents < ActiveRecord::Migration[7.1]
  def change
    # Remove or comment out the add_reference line
    # add_reference :events, :room, null: false, foreign_key: true

    # Add this line to only add the foreign key constraint
    add_foreign_key :events, :rooms, column: :room_id
  end
end

