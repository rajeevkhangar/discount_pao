# frozen_string_literal: true

class ProductOfferSerializer < ActiveModel::Serializer
  attributes :id, :price, :original_price, :product_url, :in_stock, :active, :position,
             :cashback_amount, :effective_price, :discount_percentage, :price_updated_at

  belongs_to :store, serializer: StoreSerializer
end
