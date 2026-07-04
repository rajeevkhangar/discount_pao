# frozen_string_literal: true

class CreateUsers < ActiveRecord::Migration[8.0]
  def change
    create_table :users do |t|
      t.string :email, null: false
      t.string :password_digest, null: false
      t.string :first_name, null: false
      t.string :last_name, null: false
      t.string :phone
      t.string :referral_code, null: false
      t.references :referred_by, foreign_key: { to_table: :users }
      t.integer :status, default: 0, null: false
      t.integer :role, default: 0, null: false

      t.timestamps
    end

    add_index :users, :email, unique: true
    add_index :users, :referral_code, unique: true
    add_index :users, :status
  end
end
