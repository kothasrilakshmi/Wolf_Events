class Event < ApplicationRecord
    belongs_to :room
    has_many :event_tickets, dependent: :destroy
    has_many :attendees, through: :event_tickets
    has_many :reviews, dependent: :destroy
end
