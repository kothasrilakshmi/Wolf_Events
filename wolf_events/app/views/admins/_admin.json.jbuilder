json.extract! admin, :id, :email, :password_digest, :name, :phone, :address, :credit_card_info, :created_at, :updated_at
json.url admin_url(admin, format: :json)
