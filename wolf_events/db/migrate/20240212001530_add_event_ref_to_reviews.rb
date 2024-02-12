class AddEventRefToReviews < ActiveRecord::Migration[7.1]
  def change
    add_foreign_key :reviews, :events, column: :event_id
  end
end
