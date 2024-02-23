class Attendee < ApplicationRecord
    
    has_many :event_tickets, dependent: :destroy
    has_many :events, through: :event_tickets
    has_many :reviews, dependent: :destroy
   
    validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
# Password validation (ensure you have encrypted_password in your db if using has_secure_password)
    has_secure_password
 # Mobile number validation
    validates :phone, presence: true, format: { with: /\A\d{10}\z/, message: "must be a valid 10-digit number" }
# Credit card validation (basic length check, you might want to use a gem for more comprehensive validation)
    validates :credit_card_info, presence: true, length: { is: 16 }
    validates :name, presence: true
    validates :address, presence: true
end
