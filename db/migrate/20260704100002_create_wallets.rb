# frozen_string_literal: true

class CreateWallets < ActiveRecord::Migration[8.0]
  def change
    create_table :wallets do |t|
      t.references :user, null: false, foreign_key: true, index: { unique: true }
      t.decimal :balance, precision: 12, scale: 2, default: 0.0, null: false
      t.decimal :pending_balance, precision: 12, scale: 2, default: 0.0, null: false
      t.decimal :total_earned, precision: 12, scale: 2, default: 0.0, null: false
      t.decimal :total_withdrawn, precision: 12, scale: 2, default: 0.0, null: false

      t.timestamps
    end
  end
end
