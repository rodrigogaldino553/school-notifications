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

ActiveRecord::Schema[8.1].define(version: 2026_03_13_201158) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "group_students", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "groups_id", null: false
    t.bigint "students_id", null: false
    t.datetime "updated_at", null: false
    t.index ["groups_id"], name: "index_group_students_on_groups_id"
    t.index ["students_id"], name: "index_group_students_on_students_id"
  end

  create_table "groups", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name"
    t.bigint "school_id", null: false
    t.datetime "updated_at", null: false
    t.index ["school_id"], name: "index_groups_on_school_id"
  end

  create_table "guardian_students", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "guardian_id", null: false
    t.bigint "student_id", null: false
    t.datetime "updated_at", null: false
    t.index ["guardian_id"], name: "index_guardian_students_on_guardian_id"
    t.index ["student_id"], name: "index_guardian_students_on_student_id"
  end

  create_table "guardians", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "schools", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description"
    t.string "name"
    t.datetime "updated_at", null: false
  end

  create_table "students", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email"
    t.string "name"
    t.string "type"
    t.datetime "updated_at", null: false
  end

  add_foreign_key "group_students", "groups", column: "groups_id"
  add_foreign_key "group_students", "students", column: "students_id"
  add_foreign_key "groups", "schools"
  add_foreign_key "guardian_students", "guardians"
  add_foreign_key "guardian_students", "students"
end
