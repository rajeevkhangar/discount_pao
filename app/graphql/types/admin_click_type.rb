# frozen_string_literal: true

module Types
  class AdminClickType < Types::BaseObject
    field :id, ID, null: false
    field :tracking_code, String, null: false
    field :status, String, null: false
    field :clicked_at, GraphQL::Types::ISO8601DateTime, null: false
    field :store, Types::StoreType, null: false
    field :user, Types::UserType, null: false
  end
end
