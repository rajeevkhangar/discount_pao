# frozen_string_literal: true

module Types
  class AffiliateNetworkType < Types::BaseObject
    field :id, ID, null: false
    field :name, String, null: false
    field :slug, String, null: false
    field :network_type, String, null: false
    field :affiliate_id, String, null: true
    field :active, Boolean, null: false
    field :stores_count, Integer, null: false

    def stores_count
      object.stores.count
    end
  end
end
