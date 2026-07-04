# frozen_string_literal: true

module Mutations
  class Login < BaseMutation
    description "Login with email and password"

    argument :email, String, required: true
    argument :password, String, required: true

    field :auth, Types::AuthPayloadType, null: false

    def resolve(email:, password:)
      result = AuthService.login(email: email, password: password)
      { auth: { token: result[:token], user: result[:user] } }
    rescue AuthService::AuthenticationError => e
      raise GraphQL::ExecutionError, e.message
    end
  end
end
