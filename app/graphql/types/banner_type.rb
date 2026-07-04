# frozen_string_literal: true

module Types
  class BannerType < Types::BaseObject
    field :id, ID, null: false
    field :title, String, null: false
    field :description, String, null: true
    field :badge_text, String, null: true
    field :link_url, String, null: true
    field :image_url, String, null: true
  end
end
