# frozen_string_literal: true

class CreateStores < ActiveRecord::Migration[8.0]
  def change
    create_table :stores do |t|
      t.references :category, null: false, foreign_key: true
      t.string :name, null: false
      t.string :slug, null: false
      t.text :description
      t.string :logo_url
      t.string :website_url
      t.string :affiliate_url_template
      t.decimal :cashback_rate, precision: 5, scale: 2, default: 0.0
      t.boolean :active, default: true, null: false
      t.boolean :featured, default: false, null: false
      t.integer :position, default: 0

      t.timestamps
    end

    add_index :stores, :slug, unique: true
    add_index :stores, :active
    add_index :stores, :featured
  end
end
