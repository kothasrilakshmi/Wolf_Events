class CreateAttendees < ActiveRecord::Migration[7.1]
  def change
    create_table :attendees do |t|
      t.string :email
      t.string :password_digest
      t.string :name
      t.string :phone
      t.text :address
      t.string :credit_card_info

      t.timestamps
    end
  end
end
