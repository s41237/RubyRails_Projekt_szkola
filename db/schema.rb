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

ActiveRecord::Schema[8.1].define(version: 2025_12_29_220444) do
  create_table "additional_services", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "description"
    t.string "name"
    t.datetime "updated_at", null: false
  end

  create_table "couriers", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "first_name"
    t.string "last_name"
    t.string "phone"
    t.datetime "updated_at", null: false
    t.string "vehicle"
  end

  create_table "package_services", force: :cascade do |t|
    t.integer "additional_service_id", null: false
    t.datetime "created_at", null: false
    t.integer "package_id", null: false
    t.datetime "updated_at", null: false
    t.index ["additional_service_id"], name: "index_package_services_on_additional_service_id"
    t.index ["package_id"], name: "index_package_services_on_package_id"
  end

  create_table "packages", force: :cascade do |t|
    t.integer "courier_id", null: false
    t.datetime "created_at", null: false
    t.string "receiver_address"
    t.string "sender_address"
    t.string "status"
    t.string "tracking_number"
    t.datetime "updated_at", null: false
    t.decimal "weight"
    t.index ["courier_id"], name: "index_packages_on_courier_id"
  end

  add_foreign_key "package_services", "additional_services"
  add_foreign_key "package_services", "packages"
  add_foreign_key "packages", "couriers"
end
