# frozen_string_literal: true

class ClickSerializer < ActiveModel::Serializer
  attributes :id, :affiliate_url, :redirect_url, :tracking_code, :status,
             :clicked_at, :ip_address, :store_id, :offer_id, :affiliate_network_id

  belongs_to :store, serializer: StoreSerializer
  belongs_to :offer, serializer: OfferSerializer

  def redirect_url
    object.redirect_path
  end
end
