# frozen_string_literal: true

module Types
  class CashbackTransactionType < Types::BaseObject
    field :id, ID, null: false
    field :order_amount, Float, null: false
    field :cashback_amount, Float, null: false
    field :status, String, null: false
    field :created_at, GraphQL::Types::ISO8601DateTime, null: false
    field :store, Types::StoreType, null: false
  end
end
