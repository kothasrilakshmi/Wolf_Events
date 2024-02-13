class Event < ApplicationRecord
    belongs_to :room
    has_many :event_tickets, dependent: :destroy
    has_many :attendees, through: :event_tickets
    has_many :reviews, dependent: :destroy

    validates :name, presence: true
    validates :room_id, presence: true
    validates :category, presence: true
    validates :date, presence: true
    validates :start_time, presence: true
    validates :end_time, presence: true
    validates :ticket_price, presence: true, numericality: { greater_than_or_equal_to: 0 }
    validates :seats_left, presence: true, numericality: { greater_than_or_equal_to: 0 }
end
