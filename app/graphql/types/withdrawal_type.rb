# frozen_string_literal: true

module Types
  class WithdrawalType < Types::BaseObject
    field :id, ID, null: false
    field :amount, Float, null: false
    field :payment_method, String, null: false
    field :status, String, null: false
    field :created_at, GraphQL::Types::ISO8601DateTime, null: false
  end
end
