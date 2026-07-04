# frozen_string_literal: true

class WithdrawalSerializer < ActiveModel::Serializer
  attributes :id, :amount, :payment_method, :payment_details, :status,
             :processed_at, :transaction_reference, :created_at
end
