# frozen_string_literal: true

module Mutations
  class ProcessWithdrawal < BaseMutation
    description "Admin: process pending withdrawal"

    argument :id, ID, required: true

    field :withdrawal, Types::WithdrawalType, null: false

    def resolve(id:)
      user = require_staff!
      raise GraphQL::ExecutionError, "Not authorized" if user.vendor?

      wd = Withdrawal.find(id)
      policy = WithdrawalPolicy.new(user, wd)
      raise GraphQL::ExecutionError, "Not authorized" unless policy.process_withdrawal?

      raise GraphQL::ExecutionError, "Cannot process" unless wd.process!

      { withdrawal: wd }
    end
  end
end
