# frozen_string_literal: true

module Types
  class ProductOfferType < Types::BaseObject
    field :id, ID, null: false
    field :price, Float, null: false
    field :original_price, Float, null: true
    field :product_url, String, null: true
    field :in_stock, Boolean, null: false
    field :cashback_amount, Float, null: false
    field :effective_price, Float, null: false
    field :discount_percentage, Integer, null: true
    field :store, Types::StoreType, null: false

    def cashback_amount
      object.cashback_amount.to_f
    end

    def effective_price
      object.effective_price.to_f
    end

    def price
      object.price.to_f
    end

    def original_price
      object.original_price&.to_f
    end
  end
end
