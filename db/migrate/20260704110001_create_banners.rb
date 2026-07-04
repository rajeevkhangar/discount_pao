# frozen_string_literal: true

class CreateBanners < ActiveRecord::Migration[8.0]
  def change
    create_table :banners do |t|
      t.string :title, null: false
      t.text :description
      t.string :image_url
      t.string :link_url
      t.string :badge_text
      t.integer :position, default: 0
      t.boolean :active, default: true, null: false

      t.timestamps
    end

    add_index :banners, :active
    add_index :banners, :position
  end
end
