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
  validate :seats_left_not_greater_than_capacity
  validate :end_time_after_start_time
  validate :event_date_cannot_be_in_the_past
  validate :room_availability


  private


  def room_availability
    # Check for any existing events in the same room and on the same date that overlap with the new event's timing
    overlapping_events = Event.where(room_id: room_id, date: date)
                              .where.not(id: id) # Exclude self for existing records
                              .where('(start_time < ? AND end_time > ?) OR (start_time < ? AND end_time > ?)', end_time, start_time, start_time, end_time)
  
    if overlapping_events.exists?
      errors.add(:base, 'The room is already reserved for the selected time slot on this date.')
    end
  end

private

def seats_left_not_greater_than_capacity
  if room.present? && seats_left > room.capacity
    errors.add(:seats_left, "cannot be greater than the room's capacity of #{room.capacity}")
  end
end

private

def end_time_after_start_time
  return if end_time.blank? || start_time.blank?

  if end_time < start_time
    errors.add(:end_time, "must be after the start time")
  end
end

private

  def event_date_cannot_be_in_the_past
    return if date.blank?

    if date < Date.today
      errors.add(:date, "can't be in the past")
    end
  end
end