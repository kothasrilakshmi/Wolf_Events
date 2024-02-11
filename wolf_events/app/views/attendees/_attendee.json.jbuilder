json.extract! attendee, :id, :email, :password_digest, :name, :phone, :address, :credit_card_info, :created_at, :updated_at
json.url attendee_url(attendee, format: :json)
