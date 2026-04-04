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

ActiveRecord::Schema[8.1].define(version: 2026_03_14_221809) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "companies", force: :cascade do |t|
    t.string "cnpj", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["cnpj"], name: "index_companies_on_cnpj", unique: true
  end

  create_table "employees", force: :cascade do |t|
    t.bigint "company_id", null: false
    t.string "cpf"
    t.datetime "created_at", null: false
    t.date "date_of_birth"
    t.string "department"
    t.string "job_title"
    t.string "name"
    t.integer "sex"
    t.datetime "updated_at", null: false
    t.index ["company_id"], name: "index_employees_on_company_id"
    t.index ["cpf"], name: "index_employees_on_cpf", unique: true
  end

  create_table "exam_results", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "exam_key"
    t.bigint "health_assessment_id", null: false
    t.integer "score"
    t.string "unit"
    t.datetime "updated_at", null: false
    t.decimal "value"
    t.index ["health_assessment_id"], name: "index_exam_results_on_health_assessment_id"
  end

  create_table "health_assessments", force: :cascade do |t|
    t.bigint "assessed_by_id", null: false
    t.datetime "completed_at"
    t.datetime "created_at", null: false
    t.bigint "employee_id", null: false
    t.datetime "updated_at", null: false
    t.index ["assessed_by_id"], name: "index_health_assessments_on_assessed_by_id"
    t.index ["employee_id"], name: "index_health_assessments_on_employee_id"
  end

  create_table "questionnaire_responses", force: :cascade do |t|
    t.string "answer_key"
    t.datetime "created_at", null: false
    t.bigint "health_assessment_id", null: false
    t.string "question_key"
    t.integer "score"
    t.datetime "updated_at", null: false
    t.index ["health_assessment_id"], name: "index_questionnaire_responses_on_health_assessment_id"
  end

  create_table "users", force: :cascade do |t|
    t.bigint "company_id"
    t.datetime "created_at", null: false
    t.string "email", null: false
    t.string "name", null: false
    t.string "password_digest", null: false
    t.integer "role", default: 0, null: false
    t.datetime "updated_at", null: false
    t.index ["company_id"], name: "index_users_on_company_id"
    t.index ["email"], name: "index_users_on_email", unique: true
  end

  add_foreign_key "employees", "companies"
  add_foreign_key "exam_results", "health_assessments"
  add_foreign_key "health_assessments", "employees"
  add_foreign_key "health_assessments", "users", column: "assessed_by_id"
  add_foreign_key "questionnaire_responses", "health_assessments"
  add_foreign_key "users", "companies"
end
