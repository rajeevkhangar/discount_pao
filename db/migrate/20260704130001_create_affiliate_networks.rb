# frozen_string_literal: true

class CreateAffiliateNetworks < ActiveRecord::Migration[8.0]
  def change
    create_table :affiliate_networks do |t|
      t.string :name, null: false
      t.string :slug, null: false
      t.integer :network_type, default: 0, null: false
      t.string :affiliate_id
      t.string :tracking_param, default: "sub_id"
      t.text :url_template
      t.string :postback_secret
      t.boolean :active, default: true, null: false
      t.jsonb :config, default: {}
      t.text :description

      t.timestamps
    end

    add_index :affiliate_networks, :slug, unique: true
    add_index :affiliate_networks, :network_type
    add_index :affiliate_networks, :active

    add_reference :stores, :affiliate_network, foreign_key: true

    change_table :clicks do |t|
      t.string :tracking_code
      t.references :affiliate_network, foreign_key: true
      t.integer :status, default: 0, null: false
      t.string :destination_url
      t.datetime :redirected_at
      t.datetime :converted_at
    end

    add_index :clicks, :tracking_code, unique: true
    add_index :clicks, :status

    create_table :affiliate_conversions do |t|
      t.references :click, null: false, foreign_key: true
      t.references :affiliate_network, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.references :store, null: false, foreign_key: true
      t.references :cashback_transaction, foreign_key: true
      t.string :external_order_id
      t.decimal :order_amount, precision: 12, scale: 2, default: "0.0", null: false
      t.decimal :commission_amount, precision: 12, scale: 2, default: "0.0"
      t.integer :status, default: 0, null: false
      t.jsonb :raw_payload, default: {}
      t.datetime :processed_at

      t.timestamps
    end

    add_index :affiliate_conversions, :external_order_id
    add_index :affiliate_conversions, :status
    add_index :affiliate_conversions, %i[affiliate_network_id external_order_id],
              unique: true, name: "index_affiliate_conversions_on_network_and_order"
  end
end
