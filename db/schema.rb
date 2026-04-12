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

ActiveRecord::Schema[8.1].define(version: 2026_04_12_120437) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "active_storage_attachments", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.bigint "record_id", null: false
    t.string "record_type", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.string "content_type"
    t.datetime "created_at", null: false
    t.string "filename", null: false
    t.string "key", null: false
    t.text "metadata"
    t.string "service_name", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "allowed_emails", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_allowed_emails_on_email", unique: true
  end

  create_table "audit_logs", force: :cascade do |t|
    t.string "action", null: false
    t.datetime "created_at", null: false
    t.string "ip_address"
    t.jsonb "metadata"
    t.string "page_path"
    t.string "page_title"
    t.string "user_agent"
    t.bigint "user_id", null: false
    t.index ["created_at"], name: "index_audit_logs_on_created_at"
    t.index ["user_id"], name: "index_audit_logs_on_user_id"
  end

  create_table "page_coordinators", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "page_id", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["page_id", "user_id"], name: "index_page_coordinators_on_page_id_and_user_id", unique: true
    t.index ["page_id"], name: "index_page_coordinators_on_page_id"
    t.index ["user_id"], name: "index_page_coordinators_on_user_id"
  end

  create_table "page_versions", force: :cascade do |t|
    t.text "content", default: "", null: false
    t.datetime "created_at", null: false
    t.bigint "page_id", null: false
    t.string "rationale"
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id"
    t.integer "version_number", null: false
    t.index ["page_id", "version_number"], name: "index_page_versions_on_page_id_and_version_number", unique: true
    t.index ["page_id"], name: "index_page_versions_on_page_id"
    t.index ["user_id"], name: "index_page_versions_on_user_id"
  end

  create_table "pages", force: :cascade do |t|
    t.text "content", default: ""
    t.datetime "created_at", null: false
    t.bigint "created_by_id"
    t.integer "position", default: 0, null: false
    t.string "section_slug", null: false
    t.string "slug", null: false
    t.string "title", null: false
    t.boolean "unlisted", default: false, null: false
    t.datetime "updated_at", null: false
    t.index ["created_by_id"], name: "index_pages_on_created_by_id"
    t.index ["section_slug", "slug"], name: "index_pages_on_section_slug_and_slug", unique: true
  end

  create_table "users", force: :cascade do |t|
    t.boolean "admin", default: false, null: false
    t.string "avatar_url"
    t.datetime "created_at", null: false
    t.string "description"
    t.string "email"
    t.string "google_uid"
    t.string "name"
    t.text "profile_content", default: "", null: false
    t.string "pronouns"
    t.boolean "show_email", default: true, null: false
    t.datetime "updated_at", null: false
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "audit_logs", "users"
  add_foreign_key "page_coordinators", "pages"
  add_foreign_key "page_coordinators", "users"
  add_foreign_key "page_versions", "pages"
  add_foreign_key "page_versions", "users"
  add_foreign_key "pages", "users", column: "created_by_id"
end
