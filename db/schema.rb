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

ActiveRecord::Schema[8.0].define(version: 2025_09_29_115256) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "catalogs", force: :cascade do |t|
    t.bigint "tenant_id", null: false
    t.string "name"
    t.string "whatsapp_catalog_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["tenant_id"], name: "index_catalogs_on_tenant_id"
    t.index ["whatsapp_catalog_id"], name: "index_catalogs_on_whatsapp_catalog_id"
  end

  create_table "products", force: :cascade do |t|
    t.bigint "catalog_id", null: false
    t.string "name"
    t.text "description"
    t.integer "price", null: false
    t.string "currency"
    t.string "availability", default: "in stock"
    t.string "image_url"
    t.string "whatsapp_product_id"
    t.string "retailer_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["catalog_id"], name: "index_products_on_catalog_id"
    t.index ["whatsapp_product_id"], name: "index_products_on_whatsapp_product_id"
  end

  create_table "sessions", force: :cascade do |t|
    t.bigint "tenant_id", null: false
    t.string "phone"
    t.string "locale", default: "en"
    t.string "state", default: "idle"
    t.jsonb "data", default: {}
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["tenant_id"], name: "index_sessions_on_tenant_id"
  end

  create_table "tenants", force: :cascade do |t|
    t.string "name", null: false
    t.string "business_id"
    t.string "waba_id"
    t.string "app_id"
    t.string "phone_number_id", null: false
    t.string "access_token"
    t.string "app_secret"
    t.string "webhook_verify_token"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["phone_number_id"], name: "index_tenants_on_phone_number_id", unique: true
  end

  add_foreign_key "catalogs", "tenants"
  add_foreign_key "products", "catalogs"
  add_foreign_key "sessions", "tenants"
end
