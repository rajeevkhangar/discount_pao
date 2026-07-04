# frozen_string_literal: true

module Mutations
  class BaseMutation < GraphQL::Schema::Mutation
    argument_class Types::BaseArgument
    field_class Types::BaseField
    object_class Types::BaseObject

    def current_user
      context[:current_user]
    end

    def require_user!
      raise GraphQL::ExecutionError, "Authentication required" unless current_user

      current_user
    end

    def require_staff!
      user = require_user!
      raise GraphQL::ExecutionError, "Staff access required" unless user.panel_access?

      user
    end
  end
end
