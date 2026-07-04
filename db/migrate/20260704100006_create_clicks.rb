# frozen_string_literal: true

class CreateClicks < ActiveRecord::Migration[8.0]
  def change
    create_table :clicks do |t|
      t.references :user, null: false, foreign_key: true
      t.references :store, null: false, foreign_key: true
      t.references :offer, foreign_key: true
      t.string :ip_address
      t.string :user_agent
      t.string :affiliate_url, null: false
      t.datetime :clicked_at, null: false

      t.timestamps
    end

    add_index :clicks, :clicked_at
  end
end
