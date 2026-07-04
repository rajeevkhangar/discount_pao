# frozen_string_literal: true

module Types
  class ClickType < Types::BaseObject
    field :id, ID, null: false
    field :tracking_code, String, null: false
    field :redirect_url, String, null: false
    field :affiliate_url, String, null: false
    field :clicked_at, GraphQL::Types::ISO8601DateTime, null: false
    field :store, Types::StoreType, null: false

    def redirect_url
      "/out/#{object.tracking_code}"
    end
  end
end
