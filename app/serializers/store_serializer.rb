# frozen_string_literal: true

class StoreSerializer < ActiveModel::Serializer
  attributes :id, :name, :slug, :description, :logo_url, :website_url,
             :cashback_rate, :active, :featured, :position, :category_id

  belongs_to :category, serializer: CategorySerializer
  has_many :offers, serializer: OfferSerializer, if: -> { instance_options[:include_offers] }
end
