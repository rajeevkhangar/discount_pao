# frozen_string_literal: true

module Mutations
  class CreateSupportTicket < BaseMutation
    description "Create a support ticket"

    argument :subject, String, required: true
    argument :description, String, required: true
    argument :priority, String, required: false, default_value: "medium"

    field :ticket, Types::SupportTicketType, null: false

    def resolve(subject:, description:, priority: "medium")
      user = require_user!
      ticket = user.support_tickets.create!(subject: subject, description: description, priority: priority)
      { ticket: ticket }
    rescue ActiveRecord::RecordInvalid => e
      raise GraphQL::ExecutionError, e.record.errors.full_messages.join(", ")
    end
  end
end
