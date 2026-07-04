# frozen_string_literal: true

class OfferSerializer < ActiveModel::Serializer
  attributes :id, :title, :description, :cashback_percentage, :coupon_code,
             :offer_type, :start_date, :end_date, :active, :featured, :store_id,
             :currently_active

  belongs_to :store, serializer: StoreSerializer

  def currently_active
    object.currently_active?
  end
end
