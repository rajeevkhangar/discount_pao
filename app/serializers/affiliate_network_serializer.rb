# frozen_string_literal: true

class AffiliateNetworkSerializer < ActiveModel::Serializer
  attributes :id, :name, :slug, :network_type, :description
end
