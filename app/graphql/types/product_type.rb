# frozen_string_literal: true

module Types
  class ProductType < Types::BaseObject
    field :id, ID, null: false
    field :name, String, null: false
    field :slug, String, null: false
    field :sku, String, null: false
    field :brand, String, null: true
    field :description, String, null: true
    field :image_url, String, null: true
    field :product_type, String, null: true
    field :subcategory, String, null: true
    field :variant_label, String, null: true
    field :variant_value, String, null: true
    field :features, GraphQL::Types::JSON, null: true
    field :specifications, GraphQL::Types::JSON, null: true
    field :featured, Boolean, null: false
    field :lowest_price, Float, null: true
    field :category, Types::CategoryType, null: false
    field :product_offers, [Types::ProductOfferType], null: false
    field :variants, [Types::ProductVariantType], null: false
    field :similar_products, [Types::ProductType], null: false
    field :brand_products, [Types::ProductType], null: false

    def lowest_price
      object.lowest_price&.to_f
    end

    def product_offers
      object.product_offers.active.in_stock.includes(:store).sort_by(&:effective_price)
    end

    def variants
      object.variants.map do |variant|
        {
          id: variant.id,
          slug: variant.slug,
          variant_label: variant.variant_label,
          variant_value: variant.variant_value,
          lowest_price: variant.lowest_price
        }
      end
    end

    def similar_products
      Product.active
             .where(category_id: object.category_id)
             .where.not(id: object.id)
             .ordered
             .limit(10)
    end

    def brand_products
      return [] if object.brand.blank?

      Product.active
             .where(brand: object.brand)
             .where.not(id: object.id)
             .ordered
             .limit(10)
    end
  end
end
