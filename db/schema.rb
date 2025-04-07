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

ActiveRecord::Schema[8.0].define(version: 2025_04_07_101020) do
  create_table "projects", force: :cascade do |t|
    t.text "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "tasks", force: :cascade do |t|
    t.text "title"
    t.integer "project_id", null: false
    t.date "start_date"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "parent_task_id"
    t.index ["parent_task_id"], name: "index_tasks_on_parent_task_id"
    t.index ["project_id"], name: "index_tasks_on_project_id"
    t.index ["start_date"], name: "index_tasks_on_start_date"
  end

  create_table "tasks_tasks", id: false, force: :cascade do |t|
    t.integer "task_id", null: false
    t.integer "related_task_id", null: false
    t.index ["related_task_id"], name: "index_tasks_tasks_on_related_task_id"
    t.index ["task_id"], name: "index_tasks_tasks_on_task_id"
  end

  add_foreign_key "tasks", "projects"
end
