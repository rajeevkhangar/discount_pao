# frozen_string_literal: true

class WalletSerializer < ActiveModel::Serializer
  attributes :id, :balance, :pending_balance, :total_earned, :total_withdrawn, :available_balance
end
