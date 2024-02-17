# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[7.1].define(version: 2024_02_15_042804) do
  create_table "admins", force: :cascade do |t|
    t.string "email"
    t.string "password_digest"
    t.string "name"
    t.string "phone"
    t.text "address"
    t.string "credit_card_info"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "attendees", force: :cascade do |t|
    t.string "email"
    t.string "password_digest"
    t.string "name"
    t.string "phone"
    t.text "address"
    t.string "credit_card_info"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "event_tickets", force: :cascade do |t|
    t.integer "attendee_id"
    t.integer "event_id"
    t.integer "room_id"
    t.string "confirmation_number"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "number_of_tickets"
  end

  create_table "events", force: :cascade do |t|
    t.string "name"
    t.integer "room_id"
    t.string "category"
    t.datetime "date"
    t.datetime "start_time"
    t.datetime "end_time"
    t.decimal "ticket_price"
    t.integer "seats_left"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "reviews", force: :cascade do |t|
    t.integer "attendee_id"
    t.integer "event_id"
    t.integer "rating"
    t.text "feedback"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "rooms", force: :cascade do |t|
    t.string "location"
    t.integer "capacity"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "transactions", force: :cascade do |t|
    t.integer "attendee_id", null: false
    t.integer "event_id", null: false
    t.integer "number_of_tickets"
    t.decimal "total_price"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["attendee_id"], name: "index_transactions_on_attendee_id"
    t.index ["event_id"], name: "index_transactions_on_event_id"
  end

  add_foreign_key "event_tickets", "attendees"
  add_foreign_key "event_tickets", "events"
  add_foreign_key "events", "rooms"
  add_foreign_key "reviews", "attendees"
  add_foreign_key "reviews", "events"
  add_foreign_key "transactions", "attendees"
  add_foreign_key "transactions", "events"
end
