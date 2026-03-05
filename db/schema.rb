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

ActiveRecord::Schema[8.1].define(version: 2026_03_05_000658) do
  create_table "accounts", force: :cascade do |t|
    t.float "balance"
    t.datetime "created_at", null: false
    t.string "name"
    t.datetime "updated_at", null: false
  end

  create_table "categories", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "eventual_income"
    t.string "food"
    t.integer "item_id", null: false
    t.string "leisure"
    t.string "salary"
    t.string "transport"
    t.datetime "updated_at", null: false
    t.index ["item_id"], name: "index_categories_on_item_id"
  end

  create_table "items", force: :cascade do |t|
    t.integer "account_id", null: false
    t.float "amount"
    t.datetime "created_at", null: false
    t.string "description"
    t.datetime "updated_at", null: false
    t.string "uuid"
    t.index ["account_id"], name: "index_items_on_account_id"
  end

  create_table "recurrences", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "day_of_month"
    t.date "end_date"
    t.string "frequency"
    t.integer "item_id", null: false
    t.date "start_date"
    t.datetime "updated_at", null: false
    t.index ["item_id"], name: "index_recurrences_on_item_id"
  end

  add_foreign_key "categories", "items"
  add_foreign_key "items", "accounts"
  add_foreign_key "recurrences", "items"
end
