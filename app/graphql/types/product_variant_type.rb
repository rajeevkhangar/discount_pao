# frozen_string_literal: true

module Types
  class ProductVariantType < Types::BaseObject
    field :id, ID, null: false
    field :slug, String, null: false
    field :variant_label, String, null: true
    field :variant_value, String, null: true
    field :lowest_price, Float, null: true

    def lowest_price
      object.is_a?(Hash) ? object[:lowest_price]&.to_f : object.lowest_price&.to_f
    end
  end
end
