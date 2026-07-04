# frozen_string_literal: true

module Types
  class UserType < Types::BaseObject
    field :id, ID, null: false
    field :email, String, null: false
    field :first_name, String, null: false
    field :last_name, String, null: false
    field :full_name, String, null: false
    field :phone, String, null: true
    field :referral_code, String, null: false
    field :role, String, null: false
    field :status, String, null: false
    field :panel_access, Boolean, null: false
    field :wallet, Types::WalletType, null: true

    def full_name
      object.full_name
    end

    def panel_access
      object.panel_access?
    end
  end
end
