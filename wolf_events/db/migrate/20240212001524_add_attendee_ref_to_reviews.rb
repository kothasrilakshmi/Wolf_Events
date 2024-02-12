class AddAttendeeRefToReviews < ActiveRecord::Migration[7.1]
  def change
    add_foreign_key :reviews, :attendees, column: :attendee_id
  end
end
