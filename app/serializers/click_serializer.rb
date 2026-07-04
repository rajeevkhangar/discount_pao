# frozen_string_literal: true

class ClickSerializer < ActiveModel::Serializer
  attributes :id, :affiliate_url, :clicked_at, :ip_address, :store_id, :offer_id

  belongs_to :store, serializer: StoreSerializer
  belongs_to :offer, serializer: OfferSerializer
end
