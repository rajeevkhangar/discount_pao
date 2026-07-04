# frozen_string_literal: true

module Types
  class AdminUserType < Types::BaseObject
    field :id, ID, null: false
    field :email, String, null: false
    field :full_name, String, null: false
    field :role, String, null: false
    field :status, String, null: false
    field :created_at, GraphQL::Types::ISO8601DateTime, null: false
    field :referrals_count, Integer, null: false

    def full_name
      object.full_name
    end

    def referrals_count
      object.referrals.count
    end
  end
end
