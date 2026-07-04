# frozen_string_literal: true

class CreateCashbackTransactions < ActiveRecord::Migration[8.0]
  def change
    create_table :cashback_transactions do |t|
      t.references :user, null: false, foreign_key: true
      t.references :store, null: false, foreign_key: true
      t.references :click, foreign_key: true
      t.string :external_order_id
      t.decimal :order_amount, precision: 12, scale: 2, default: 0.0, null: false
      t.decimal :cashback_amount, precision: 12, scale: 2, default: 0.0, null: false
      t.integer :status, default: 0, null: false
      t.datetime :purchase_date
      t.datetime :confirmed_at

      t.timestamps
    end

    add_index :cashback_transactions, :status
    add_index :cashback_transactions, :external_order_id
  end
end
