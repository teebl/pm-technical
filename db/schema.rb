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

ActiveRecord::Schema[8.0].define(version: 2025_05_27_001047) do
  create_table "adverse_interactions", force: :cascade do |t|
    t.integer "medication1_id"
    t.integer "medication2_id"
    t.text "description", null: false
    t.string "severity", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["medication1_id", "medication2_id"], name: "idx_on_medication1_id_medication2_id_b7400fbb3a", unique: true
    t.index ["medication1_id"], name: "index_adverse_interactions_on_medication1_id"
    t.index ["medication2_id"], name: "index_adverse_interactions_on_medication2_id"
  end

  create_table "medications", force: :cascade do |t|
    t.string "name"
    t.string "dosage"
    t.string "frequency"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "patient_medications", force: :cascade do |t|
    t.integer "patient_id", null: false
    t.integer "medication_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["medication_id"], name: "index_patient_medications_on_medication_id"
    t.index ["patient_id"], name: "index_patient_medications_on_patient_id"
  end

  create_table "patients", force: :cascade do |t|
    t.date "date_of_birth"
    t.string "gender"
    t.string "phone"
    t.text "address"
    t.string "insurance_provider"
    t.string "policy_number"
    t.integer "user_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "practitioner_id"
    t.index ["practitioner_id"], name: "index_patients_on_practitioner_id"
    t.index ["user_id"], name: "index_patients_on_user_id"
  end

  create_table "practitioners", force: :cascade do |t|
    t.integer "user_id", null: false
    t.string "specialty"
    t.string "license_number"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_practitioners_on_user_id"
  end

  create_table "sessions", force: :cascade do |t|
    t.integer "user_id", null: false
    t.string "ip_address"
    t.string "user_agent"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_sessions_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "email_address", null: false
    t.string "password_digest", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "first_name"
    t.string "last_name"
    t.integer "role", default: 0, null: false
    t.index ["email_address"], name: "index_users_on_email_address", unique: true
    t.index ["role"], name: "index_users_on_role"
  end

  add_foreign_key "adverse_interactions", "medications", column: "medication1_id"
  add_foreign_key "adverse_interactions", "medications", column: "medication2_id"
  add_foreign_key "patient_medications", "medications"
  add_foreign_key "patient_medications", "patients"
  add_foreign_key "patients", "practitioners"
  add_foreign_key "patients", "users"
  add_foreign_key "practitioners", "users"
  add_foreign_key "sessions", "users"
end
