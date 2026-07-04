# frozen_string_literal: true

class CreateWithdrawals < ActiveRecord::Migration[8.0]
  def change
    create_table :withdrawals do |t|
      t.references :user, null: false, foreign_key: true
      t.decimal :amount, precision: 12, scale: 2, null: false
      t.integer :payment_method, null: false
      t.jsonb :payment_details, default: {}
      t.integer :status, default: 0, null: false
      t.datetime :processed_at
      t.string :transaction_reference

      t.timestamps
    end

    add_index :withdrawals, :status
    add_index :withdrawals, :payment_method
  end
end
