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

ActiveRecord::Schema[8.1].define(version: 2026_06_13_220448) do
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

  create_table "books", force: :cascade do |t|
    t.string "author"
    t.datetime "created_at", null: false
    t.text "description"
    t.string "genres"
    t.string "status", default: "unread", null: false
    t.string "themes"
    t.string "title"
    t.datetime "updated_at", null: false
    t.integer "year"
  end

  create_table "chapter_characters", force: :cascade do |t|
    t.integer "chapter_id", null: false
    t.integer "character_id", null: false
    t.datetime "created_at", null: false
    t.string "status", default: "present", null: false
    t.text "summary"
    t.datetime "updated_at", null: false
    t.index ["chapter_id", "character_id"], name: "index_chapter_characters_on_chapter_id_and_character_id", unique: true
    t.index ["chapter_id"], name: "index_chapter_characters_on_chapter_id"
    t.index ["character_id"], name: "index_chapter_characters_on_character_id"
  end

  create_table "chapter_locations", force: :cascade do |t|
    t.integer "chapter_id", null: false
    t.datetime "created_at", null: false
    t.integer "location_id", null: false
    t.datetime "updated_at", null: false
    t.index ["chapter_id", "location_id"], name: "index_chapter_locations_on_chapter_id_and_location_id", unique: true
    t.index ["chapter_id"], name: "index_chapter_locations_on_chapter_id"
    t.index ["location_id"], name: "index_chapter_locations_on_location_id"
  end

  create_table "chapters", force: :cascade do |t|
    t.integer "book_id", null: false
    t.datetime "created_at", null: false
    t.text "description"
    t.integer "number"
    t.string "title"
    t.datetime "updated_at", null: false
    t.index ["book_id"], name: "index_chapters_on_book_id"
  end

  create_table "character_relationships", force: :cascade do |t|
    t.integer "character_id", null: false
    t.datetime "created_at", null: false
    t.text "description"
    t.string "kind", null: false
    t.integer "related_character_id", null: false
    t.datetime "updated_at", null: false
    t.index ["character_id", "related_character_id", "kind"], name: "index_character_relationships_uniqueness", unique: true
    t.index ["character_id"], name: "index_character_relationships_on_character_id"
    t.index ["related_character_id"], name: "index_character_relationships_on_related_character_id"
  end

  create_table "characters", force: :cascade do |t|
    t.integer "book_id", null: false
    t.datetime "created_at", null: false
    t.text "description"
    t.string "name"
    t.string "role"
    t.datetime "updated_at", null: false
    t.index ["book_id"], name: "index_characters_on_book_id"
  end

  create_table "event_characters", force: :cascade do |t|
    t.integer "character_id", null: false
    t.datetime "created_at", null: false
    t.integer "event_id", null: false
    t.datetime "updated_at", null: false
    t.index ["character_id"], name: "index_event_characters_on_character_id"
    t.index ["event_id", "character_id"], name: "index_event_characters_on_event_id_and_character_id", unique: true
    t.index ["event_id"], name: "index_event_characters_on_event_id"
  end

  create_table "events", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description"
    t.integer "eventable_id", null: false
    t.string "eventable_type", null: false
    t.integer "location_id"
    t.integer "position"
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.index ["eventable_type", "eventable_id"], name: "index_events_on_eventable"
    t.index ["location_id"], name: "index_events_on_location_id"
  end

  create_table "locations", force: :cascade do |t|
    t.integer "book_id", null: false
    t.datetime "created_at", null: false
    t.text "description"
    t.string "name"
    t.datetime "updated_at", null: false
    t.index ["book_id"], name: "index_locations_on_book_id"
  end

  create_table "notes", force: :cascade do |t|
    t.text "body"
    t.datetime "created_at", null: false
    t.integer "notable_id", null: false
    t.string "notable_type", null: false
    t.datetime "updated_at", null: false
    t.index ["notable_type", "notable_id"], name: "index_notes_on_notable"
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "chapter_characters", "chapters"
  add_foreign_key "chapter_characters", "characters"
  add_foreign_key "chapter_locations", "chapters"
  add_foreign_key "chapter_locations", "locations"
  add_foreign_key "chapters", "books"
  add_foreign_key "character_relationships", "characters"
  add_foreign_key "character_relationships", "characters", column: "related_character_id"
  add_foreign_key "characters", "books"
  add_foreign_key "event_characters", "characters"
  add_foreign_key "event_characters", "events"
  add_foreign_key "events", "locations"
  add_foreign_key "locations", "books"
end
