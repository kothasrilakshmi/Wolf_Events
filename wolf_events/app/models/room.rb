class Room < ApplicationRecord
    has_many :events, dependent: :destroy
    def is_available?(start_time, end_time)
        events.none? { |event| 
        (start_time...end_time).overlaps?(event.start_time...event.end_time)
      }   
    end
end
