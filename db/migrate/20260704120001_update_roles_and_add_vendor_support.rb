# frozen_string_literal: true

class UpdateRolesAndAddVendorSupport < ActiveRecord::Migration[8.0]
  def up
    # admin was 1, new admin is 3
    execute "UPDATE users SET role = 3 WHERE role = 1"

    add_reference :stores, :vendor, foreign_key: { to_table: :users }, index: true

    create_table :support_tickets do |t|
      t.references :user, null: false, foreign_key: true
      t.references :assigned_to, foreign_key: { to_table: :users }
      t.string :subject, null: false
      t.text :description, null: false
      t.integer :status, default: 0, null: false
      t.integer :priority, default: 1, null: false
      t.text :admin_notes
      t.datetime :resolved_at

      t.timestamps
    end

    add_index :support_tickets, :status
    add_index :support_tickets, :priority

    create_table :app_settings do |t|
      t.string :key, null: false
      t.text :value
      t.string :value_type, default: "string"
      t.text :description

      t.timestamps
    end

    add_index :app_settings, :key, unique: true
  end

  def down
    drop_table :app_settings
    drop_table :support_tickets
    remove_reference :stores, :vendor
    execute "UPDATE users SET role = 1 WHERE role = 3"
  end
end
