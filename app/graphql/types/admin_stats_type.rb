# frozen_string_literal: true

module Types
  class AdminStatsType < Types::BaseObject
    field :users_count, Integer, null: true
    field :stores_count, Integer, null: false
    field :pending_cashbacks, Integer, null: false
    field :pending_withdrawals, Integer, null: true
    field :clicks_today, Integer, null: false
  end
end
