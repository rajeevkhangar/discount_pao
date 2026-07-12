# frozen_string_literal: true

class ProductSerializer < ActiveModel::Serializer
  attributes :id, :name, :slug, :sku, :product_group_key, :brand, :description,
             :image_url, :images, :product_type, :subcategory,
             :variant_label, :variant_value, :features, :specifications,
             :active, :featured, :position, :category_id, :lowest_price

  belongs_to :category, serializer: CategorySerializer
  has_many :product_offers, serializer: ProductOfferSerializer, if: -> { instance_options[:include_offers] }
  attribute :variants, if: -> { instance_options[:include_variants] }

  def lowest_price
    object.lowest_price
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
end
