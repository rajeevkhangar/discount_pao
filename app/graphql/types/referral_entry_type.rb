# frozen_string_literal: true

module Types
  class ReferralEntryType < Types::BaseObject
    field :id, ID, null: false
    field :name, String, null: false
    field :email, String, null: false
    field :joined_at, GraphQL::Types::ISO8601DateTime, null: false
    field :total_earned, Float, null: false

    def name
      object.full_name
    end

    def joined_at
      object.created_at
    end

    def total_earned
      object.cashback_transactions.confirmed.sum(:cashback_amount)
    end
  end
end
