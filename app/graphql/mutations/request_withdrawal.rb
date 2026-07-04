# frozen_string_literal: true

module Mutations
  class RequestWithdrawal < BaseMutation
    description "Request a wallet withdrawal"

    argument :amount, Float, required: true
    argument :payment_method, String, required: true
    argument :payment_details, String, required: false

    field :withdrawal, Types::WithdrawalType, null: false

    def resolve(amount:, payment_method:, payment_details: nil)
      user = require_user!
      withdrawal = user.withdrawals.create!(
        amount: amount,
        payment_method: payment_method,
        payment_details: payment_details
      )
      { withdrawal: withdrawal }
    rescue ActiveRecord::RecordInvalid => e
      raise GraphQL::ExecutionError, e.record.errors.full_messages.join(", ")
    end
  end
end
