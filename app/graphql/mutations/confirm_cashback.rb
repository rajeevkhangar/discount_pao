# frozen_string_literal: true

module Mutations
  class ConfirmCashback < BaseMutation
    description "Admin: confirm pending cashback"

    argument :id, ID, required: true

    field :cashback, Types::CashbackTransactionType, null: false

    def resolve(id:)
      user = require_staff!
      tx = CashbackTransaction.find(id)
      policy = CashbackTransactionPolicy.new(user, tx)
      raise GraphQL::ExecutionError, "Not authorized" unless policy.confirm?

      tx.confirm!
      ReferralService.confirm_signup_bonus!(tx.user)
      ReferralService.credit_referral_commission!(tx)
      { cashback: tx }
    end
  end
end
