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

  def is_valid_event?(date,time,seats_left)
    datetime = DateTime.parse("#{date.strftime('%Y-%m-%d')} #{time.strftime('%H:%M:%S')}")
    return datetime > DateTime.now && seats_left > 0
  end

  private

  def seats_left_not_greater_than_capacity
    if room.present? && seats_left > room.capacity
      errors.add(:seats_left, "cannot be greater than the room's capacity of #{room.capacity}")
    end
  end

  def end_time_after_start_time
    if start_time.present? && end_time.present? && end_time < start_time
      errors.add(:end_time, "must be after the start time")
    end
  end

  
  
end
