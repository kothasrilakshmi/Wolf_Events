class Transaction < ApplicationRecord
  belongs_to :attendee
  belongs_to :event
  belongs_to :event_ticket
end
