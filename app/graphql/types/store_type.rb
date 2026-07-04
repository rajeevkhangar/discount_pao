# frozen_string_literal: true

module Types
  class StoreType < Types::BaseObject
    field :id, ID, null: false
    field :name, String, null: false
    field :slug, String, null: false
    field :description, String, null: true
    field :logo_url, String, null: true
    field :website_url, String, null: true
    field :cashback_rate, Float, null: false
    field :featured, Boolean, null: false
    field :active, Boolean, null: false
    field :category, Types::CategoryType, null: false
    field :offers, [Types::OfferType], null: false

    def offers
      object.offers.active.order(created_at: :desc)
    end
  end
end
