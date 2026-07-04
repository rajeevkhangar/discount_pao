# frozen_string_literal: true

module Types
  class WalletType < Types::BaseObject
    field :balance, Float, null: false
    field :pending_balance, Float, null: false
    field :total_earned, Float, null: false
    field :total_withdrawn, Float, null: false
    field :available_balance, Float, null: false

    def available_balance
      object.balance.to_f
    end
  end
end
