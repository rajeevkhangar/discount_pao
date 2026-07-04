# frozen_string_literal: true

class CreateWalletTransactions < ActiveRecord::Migration[8.0]
  def change
    create_table :wallet_transactions do |t|
      t.references :user, null: false, foreign_key: true
      t.references :wallet, null: false, foreign_key: true
      t.decimal :amount, precision: 12, scale: 2, null: false
      t.integer :transaction_type, null: false
      t.integer :status, default: 0, null: false
      t.string :reference_type
      t.bigint :reference_id
      t.text :description
      t.decimal :balance_after, precision: 12, scale: 2

      t.timestamps
    end

    add_index :wallet_transactions, [:reference_type, :reference_id]
    add_index :wallet_transactions, :transaction_type
    add_index :wallet_transactions, :status
  end
end
