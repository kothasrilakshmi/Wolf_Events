class EventTicket < ApplicationRecord
    belongs_to :attendee
    belongs_to :event
    validates :number_of_tickets, presence: true, numericality: { greater_than: 0 }
    has_many :transactions
end
