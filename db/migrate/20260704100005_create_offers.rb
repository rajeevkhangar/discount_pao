# frozen_string_literal: true

class CreateOffers < ActiveRecord::Migration[8.0]
  def change
    create_table :offers do |t|
      t.references :store, null: false, foreign_key: true
      t.string :title, null: false
      t.text :description
      t.decimal :cashback_percentage, precision: 5, scale: 2, default: 0.0
      t.string :coupon_code
      t.integer :offer_type, default: 0, null: false
      t.datetime :start_date
      t.datetime :end_date
      t.boolean :active, default: true, null: false
      t.boolean :featured, default: false, null: false

      t.timestamps
    end

    add_index :offers, :active
    add_index :offers, :featured
    add_index :offers, :offer_type
  end
end
