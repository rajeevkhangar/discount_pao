# frozen_string_literal: true

class CategorySerializer < ActiveModel::Serializer
  attributes :id, :name, :slug, :description, :icon_url, :position, :active

  has_many :stores, serializer: StoreSerializer, if: -> { instance_options[:include_stores] }
end
