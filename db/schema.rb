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

ActiveRecord::Schema[8.1].define(version: 2026_07_12_173000) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "affiliate_conversions", force: :cascade do |t|
    t.bigint "affiliate_network_id", null: false
    t.bigint "cashback_transaction_id"
    t.bigint "click_id", null: false
    t.decimal "commission_amount", precision: 12, scale: 2, default: "0.0"
    t.datetime "created_at", null: false
    t.string "external_order_id"
    t.decimal "order_amount", precision: 12, scale: 2, default: "0.0", null: false
    t.datetime "processed_at"
    t.jsonb "raw_payload", default: {}
    t.integer "status", default: 0, null: false
    t.bigint "store_id", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["affiliate_network_id", "external_order_id"], name: "index_affiliate_conversions_on_network_and_order", unique: true
    t.index ["affiliate_network_id"], name: "index_affiliate_conversions_on_affiliate_network_id"
    t.index ["cashback_transaction_id"], name: "index_affiliate_conversions_on_cashback_transaction_id"
    t.index ["click_id"], name: "index_affiliate_conversions_on_click_id"
    t.index ["external_order_id"], name: "index_affiliate_conversions_on_external_order_id"
    t.index ["status"], name: "index_affiliate_conversions_on_status"
    t.index ["store_id"], name: "index_affiliate_conversions_on_store_id"
    t.index ["user_id"], name: "index_affiliate_conversions_on_user_id"
  end

  create_table "affiliate_networks", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.string "affiliate_id"
    t.jsonb "config", default: {}
    t.datetime "created_at", null: false
    t.text "description"
    t.string "name", null: false
    t.integer "network_type", default: 0, null: false
    t.string "postback_secret"
    t.string "slug", null: false
    t.string "tracking_param", default: "sub_id"
    t.datetime "updated_at", null: false
    t.text "url_template"
    t.index ["active"], name: "index_affiliate_networks_on_active"
    t.index ["network_type"], name: "index_affiliate_networks_on_network_type"
    t.index ["slug"], name: "index_affiliate_networks_on_slug", unique: true
  end

  create_table "app_settings", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description"
    t.string "key", null: false
    t.datetime "updated_at", null: false
    t.text "value"
    t.string "value_type", default: "string"
    t.index ["key"], name: "index_app_settings_on_key", unique: true
  end

  create_table "banners", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.string "badge_text"
    t.datetime "created_at", null: false
    t.text "description"
    t.string "image_url"
    t.string "link_url"
    t.integer "position", default: 0
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.index ["active"], name: "index_banners_on_active"
    t.index ["position"], name: "index_banners_on_position"
  end

  create_table "cashback_transactions", force: :cascade do |t|
    t.decimal "cashback_amount", precision: 12, scale: 2, default: "0.0", null: false
    t.bigint "click_id"
    t.datetime "confirmed_at"
    t.datetime "created_at", null: false
    t.string "external_order_id"
    t.decimal "order_amount", precision: 12, scale: 2, default: "0.0", null: false
    t.datetime "purchase_date"
    t.integer "status", default: 0, null: false
    t.bigint "store_id", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["click_id"], name: "index_cashback_transactions_on_click_id"
    t.index ["external_order_id"], name: "index_cashback_transactions_on_external_order_id"
    t.index ["status"], name: "index_cashback_transactions_on_status"
    t.index ["store_id"], name: "index_cashback_transactions_on_store_id"
    t.index ["user_id"], name: "index_cashback_transactions_on_user_id"
  end

  create_table "categories", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.datetime "created_at", null: false
    t.text "description"
    t.string "icon_url"
    t.string "name", null: false
    t.integer "position", default: 0
    t.string "slug", null: false
    t.datetime "updated_at", null: false
    t.index ["active"], name: "index_categories_on_active"
    t.index ["slug"], name: "index_categories_on_slug", unique: true
  end

  create_table "clicks", force: :cascade do |t|
    t.bigint "affiliate_network_id"
    t.string "affiliate_url", null: false
    t.datetime "clicked_at", null: false
    t.datetime "converted_at"
    t.datetime "created_at", null: false
    t.string "destination_url"
    t.string "ip_address"
    t.bigint "offer_id"
    t.bigint "product_id"
    t.datetime "redirected_at"
    t.integer "status", default: 0, null: false
    t.bigint "store_id", null: false
    t.string "tracking_code"
    t.datetime "updated_at", null: false
    t.string "user_agent"
    t.bigint "user_id", null: false
    t.index ["affiliate_network_id"], name: "index_clicks_on_affiliate_network_id"
    t.index ["clicked_at"], name: "index_clicks_on_clicked_at"
    t.index ["offer_id"], name: "index_clicks_on_offer_id"
    t.index ["product_id"], name: "index_clicks_on_product_id"
    t.index ["status"], name: "index_clicks_on_status"
    t.index ["store_id"], name: "index_clicks_on_store_id"
    t.index ["tracking_code"], name: "index_clicks_on_tracking_code", unique: true
    t.index ["user_id"], name: "index_clicks_on_user_id"
  end

  create_table "offers", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.decimal "cashback_percentage", precision: 5, scale: 2, default: "0.0"
    t.string "coupon_code"
    t.datetime "created_at", null: false
    t.text "description"
    t.datetime "end_date"
    t.boolean "featured", default: false, null: false
    t.integer "offer_type", default: 0, null: false
    t.datetime "start_date"
    t.bigint "store_id", null: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.index ["active"], name: "index_offers_on_active"
    t.index ["featured"], name: "index_offers_on_featured"
    t.index ["offer_type"], name: "index_offers_on_offer_type"
    t.index ["store_id"], name: "index_offers_on_store_id"
  end

  create_table "product_offers", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.datetime "created_at", null: false
    t.boolean "in_stock", default: true, null: false
    t.decimal "original_price", precision: 10, scale: 2
    t.integer "position", default: 0
    t.decimal "price", precision: 10, scale: 2, null: false
    t.datetime "price_updated_at"
    t.bigint "product_id", null: false
    t.string "product_url"
    t.bigint "store_id", null: false
    t.datetime "updated_at", null: false
    t.index ["active"], name: "index_product_offers_on_active"
    t.index ["product_id", "store_id"], name: "index_product_offers_on_product_id_and_store_id", unique: true
    t.index ["product_id"], name: "index_product_offers_on_product_id"
    t.index ["store_id"], name: "index_product_offers_on_store_id"
  end

  create_table "products", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.string "brand"
    t.bigint "category_id", null: false
    t.datetime "created_at", null: false
    t.text "description"
    t.boolean "featured", default: false, null: false
    t.jsonb "features", default: {}
    t.string "image_url"
    t.jsonb "images", default: []
    t.string "name", null: false
    t.integer "position", default: 0
    t.string "product_group_key"
    t.string "product_type"
    t.string "sku", null: false
    t.string "slug", null: false
    t.jsonb "specifications", default: {}
    t.string "subcategory"
    t.datetime "updated_at", null: false
    t.string "variant_label"
    t.string "variant_value"
    t.index ["active"], name: "index_products_on_active"
    t.index ["brand"], name: "index_products_on_brand"
    t.index ["category_id"], name: "index_products_on_category_id"
    t.index ["featured"], name: "index_products_on_featured"
    t.index ["product_group_key"], name: "index_products_on_product_group_key"
    t.index ["sku"], name: "index_products_on_sku", unique: true
    t.index ["slug"], name: "index_products_on_slug", unique: true
  end

  create_table "stores", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.bigint "affiliate_network_id"
    t.string "affiliate_url_template"
    t.decimal "cashback_rate", precision: 5, scale: 2, default: "0.0"
    t.bigint "category_id", null: false
    t.datetime "created_at", null: false
    t.text "description"
    t.boolean "featured", default: false, null: false
    t.string "logo_url"
    t.string "name", null: false
    t.integer "position", default: 0
    t.string "slug", null: false
    t.datetime "updated_at", null: false
    t.bigint "vendor_id"
    t.string "website_url"
    t.index ["active"], name: "index_stores_on_active"
    t.index ["affiliate_network_id"], name: "index_stores_on_affiliate_network_id"
    t.index ["category_id"], name: "index_stores_on_category_id"
    t.index ["featured"], name: "index_stores_on_featured"
    t.index ["slug"], name: "index_stores_on_slug", unique: true
    t.index ["vendor_id"], name: "index_stores_on_vendor_id"
  end

  create_table "support_tickets", force: :cascade do |t|
    t.text "admin_notes"
    t.bigint "assigned_to_id"
    t.datetime "created_at", null: false
    t.text "description", null: false
    t.integer "priority", default: 1, null: false
    t.datetime "resolved_at"
    t.integer "status", default: 0, null: false
    t.string "subject", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["assigned_to_id"], name: "index_support_tickets_on_assigned_to_id"
    t.index ["priority"], name: "index_support_tickets_on_priority"
    t.index ["status"], name: "index_support_tickets_on_status"
    t.index ["user_id"], name: "index_support_tickets_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", null: false
    t.string "first_name", null: false
    t.string "last_name", null: false
    t.string "password_digest", null: false
    t.string "phone"
    t.string "referral_code", null: false
    t.bigint "referred_by_id"
    t.integer "role", default: 0, null: false
    t.integer "status", default: 0, null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["referral_code"], name: "index_users_on_referral_code", unique: true
    t.index ["referred_by_id"], name: "index_users_on_referred_by_id"
    t.index ["status"], name: "index_users_on_status"
  end

  create_table "wallet_transactions", force: :cascade do |t|
    t.decimal "amount", precision: 12, scale: 2, null: false
    t.decimal "balance_after", precision: 12, scale: 2
    t.datetime "created_at", null: false
    t.text "description"
    t.bigint "reference_id"
    t.string "reference_type"
    t.integer "status", default: 0, null: false
    t.integer "transaction_type", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.bigint "wallet_id", null: false
    t.index ["reference_type", "reference_id"], name: "index_wallet_transactions_on_reference_type_and_reference_id"
    t.index ["status"], name: "index_wallet_transactions_on_status"
    t.index ["transaction_type"], name: "index_wallet_transactions_on_transaction_type"
    t.index ["user_id"], name: "index_wallet_transactions_on_user_id"
    t.index ["wallet_id"], name: "index_wallet_transactions_on_wallet_id"
  end

  create_table "wallets", force: :cascade do |t|
    t.decimal "balance", precision: 12, scale: 2, default: "0.0", null: false
    t.datetime "created_at", null: false
    t.decimal "pending_balance", precision: 12, scale: 2, default: "0.0", null: false
    t.decimal "total_earned", precision: 12, scale: 2, default: "0.0", null: false
    t.decimal "total_withdrawn", precision: 12, scale: 2, default: "0.0", null: false
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["user_id"], name: "index_wallets_on_user_id", unique: true
  end

  create_table "withdrawals", force: :cascade do |t|
    t.decimal "amount", precision: 12, scale: 2, null: false
    t.datetime "created_at", null: false
    t.jsonb "payment_details", default: {}
    t.integer "payment_method", null: false
    t.datetime "processed_at"
    t.integer "status", default: 0, null: false
    t.string "transaction_reference"
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["payment_method"], name: "index_withdrawals_on_payment_method"
    t.index ["status"], name: "index_withdrawals_on_status"
    t.index ["user_id"], name: "index_withdrawals_on_user_id"
  end

  add_foreign_key "affiliate_conversions", "affiliate_networks"
  add_foreign_key "affiliate_conversions", "cashback_transactions"
  add_foreign_key "affiliate_conversions", "clicks"
  add_foreign_key "affiliate_conversions", "stores"
  add_foreign_key "affiliate_conversions", "users"
  add_foreign_key "cashback_transactions", "clicks"
  add_foreign_key "cashback_transactions", "stores"
  add_foreign_key "cashback_transactions", "users"
  add_foreign_key "clicks", "affiliate_networks"
  add_foreign_key "clicks", "offers"
  add_foreign_key "clicks", "products"
  add_foreign_key "clicks", "stores"
  add_foreign_key "clicks", "users"
  add_foreign_key "offers", "stores"
  add_foreign_key "product_offers", "products"
  add_foreign_key "product_offers", "stores"
  add_foreign_key "products", "categories"
  add_foreign_key "stores", "affiliate_networks"
  add_foreign_key "stores", "categories"
  add_foreign_key "stores", "users", column: "vendor_id"
  add_foreign_key "support_tickets", "users"
  add_foreign_key "support_tickets", "users", column: "assigned_to_id"
  add_foreign_key "users", "users", column: "referred_by_id"
  add_foreign_key "wallet_transactions", "users"
  add_foreign_key "wallet_transactions", "wallets"
  add_foreign_key "wallets", "users"
  add_foreign_key "withdrawals", "users"
end
