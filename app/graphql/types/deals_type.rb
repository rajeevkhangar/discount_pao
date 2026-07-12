# frozen_string_literal: true

module Types
  class DealsType < Types::BaseObject
    field :top_coupons, [Types::OfferType], null: false
    field :featured_deals, [Types::OfferType], null: false
    field :top_cashback_stores, [Types::StoreType], null: false
    field :featured_products, [Types::ProductType], null: false
  end
end
