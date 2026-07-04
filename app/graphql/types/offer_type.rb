# frozen_string_literal: true

module Types
  class OfferType < Types::BaseObject
    field :id, ID, null: false
    field :title, String, null: false
    field :description, String, null: true
    field :cashback_percentage, Float, null: false
    field :coupon_code, String, null: true
    field :offer_type, String, null: false
    field :featured, Boolean, null: false
    field :active, Boolean, null: false
    field :store, Types::StoreType, null: false
  end
end
