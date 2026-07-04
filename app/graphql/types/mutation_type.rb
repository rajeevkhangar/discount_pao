# frozen_string_literal: true

module Types
  class MutationType < Types::BaseObject
    field :login, mutation: Mutations::Login
    field :register, mutation: Mutations::Register
    field :track_click, mutation: Mutations::TrackClick
    field :request_withdrawal, mutation: Mutations::RequestWithdrawal
    field :create_support_ticket, mutation: Mutations::CreateSupportTicket
    field :confirm_cashback, mutation: Mutations::ConfirmCashback
    field :process_withdrawal, mutation: Mutations::ProcessWithdrawal
  end
end
