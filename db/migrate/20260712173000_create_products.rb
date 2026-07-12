# frozen_string_literal: true

class CreateProducts < ActiveRecord::Migration[8.1]
  def change
    create_table :products do |t|
      t.string :name, null: false
      t.string :slug, null: false
      t.string :sku, null: false
      t.string :product_group_key
      t.string :brand
      t.text :description
      t.string :image_url
      t.jsonb :images, default: []
      t.string :product_type
      t.string :subcategory
      t.string :variant_label
      t.string :variant_value
      t.jsonb :features, default: {}
      t.jsonb :specifications, default: {}
      t.references :category, null: false, foreign_key: true
      t.boolean :active, default: true, null: false
      t.boolean :featured, default: false, null: false
      t.integer :position, default: 0
      t.timestamps
    end

    add_index :products, :slug, unique: true
    add_index :products, :sku, unique: true
    add_index :products, :product_group_key
    add_index :products, :brand
    add_index :products, :active
    add_index :products, :featured

    create_table :product_offers do |t|
      t.references :product, null: false, foreign_key: true
      t.references :store, null: false, foreign_key: true
      t.decimal :price, precision: 10, scale: 2, null: false
      t.decimal :original_price, precision: 10, scale: 2
      t.string :product_url
      t.boolean :in_stock, default: true, null: false
      t.boolean :active, default: true, null: false
      t.datetime :price_updated_at
      t.integer :position, default: 0
      t.timestamps
    end

    add_index :product_offers, %i[product_id store_id], unique: true
    add_index :product_offers, :active

    add_reference :clicks, :product, foreign_key: true, null: true
  end
end
