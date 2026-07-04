# frozen_string_literal: true

module Mutations
  class Register < BaseMutation
    description "Register a new customer account"

    argument :email, String, required: true
    argument :password, String, required: true
    argument :password_confirmation, String, required: true
    argument :first_name, String, required: true
    argument :last_name, String, required: true
    argument :phone, String, required: false
    argument :referral_code_used, String, required: false

    field :auth, Types::AuthPayloadType, null: false

    def resolve(**args)
      result = AuthService.register(args)
      { auth: { token: result[:token], user: result[:user] } }
    rescue AuthService::AuthenticationError => e
      raise GraphQL::ExecutionError, e.message
    end
  end
end
