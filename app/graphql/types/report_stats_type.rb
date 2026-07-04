# frozen_string_literal: true

module Types
  class ReportStatsType < Types::BaseObject
    field :total_clicks, Integer, null: false
    field :clicks_this_month, Integer, null: false
    field :total_cashback_amount, Float, null: false
    field :pending_cashback_amount, Float, null: false
    field :total_users, Integer, null: false
    field :active_stores, Integer, null: false
    field :cashbacks_by_status, GraphQL::Types::JSON, null: false
    field :top_stores_by_clicks, GraphQL::Types::JSON, null: false
  end
end
