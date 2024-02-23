class ApplicationRecord < ActiveRecord::Base
  primary_abstract_class
  def booked_events
    Event.joins(:event_tickets).where(event_tickets: { booked_for: self.id })
  end
end
