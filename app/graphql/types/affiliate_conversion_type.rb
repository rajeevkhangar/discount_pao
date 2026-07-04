# frozen_string_literal: true

module Types
  class AffiliateConversionType < Types::BaseObject
    field :id, ID, null: false
    field :external_order_id, String, null: true
    field :order_amount, Float, null: false
    field :commission_amount, Float, null: true
    field :status, String, null: false
    field :created_at, GraphQL::Types::ISO8601DateTime, null: false
    field :store, Types::StoreType, null: false
    field :user, Types::UserType, null: false
    field :affiliate_network, Types::AffiliateNetworkType, null: false
  end
end
