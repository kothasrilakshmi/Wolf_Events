class Room < ApplicationRecord

  validates :location, presence: true
  validates :capacity, presence: true


    has_many :events, dependent: :destroy
    def is_available?(date,start_time, end_time)
        start_time_only = start_time.to_time.change(year: 2000, month: 1, day: 1)
        end_time_only = end_time.to_time.change(year: 2000, month: 1, day: 1)
        available = true 
        events.each do |event| 
          event_start_time_only = event.start_time.to_time.change(year: 2000, month: 1, day: 1)
          event_end_time_only = event.end_time.to_time.change(year: 2000, month: 1, day: 1)
          time_overlap = (start_time_only...end_time_only).overlaps?(event_start_time_only...event_end_time_only)
          if time_overlap && event.date == date
            available = false
            next
          end
        end
        return available
      end
end
