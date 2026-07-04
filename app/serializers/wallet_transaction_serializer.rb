# frozen_string_literal: true

class WalletTransactionSerializer < ActiveModel::Serializer
  attributes :id, :amount, :transaction_type, :status, :description,
             :balance_after, :created_at
end
