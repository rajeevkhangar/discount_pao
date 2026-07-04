# frozen_string_literal: true

class UserSerializer < ActiveModel::Serializer
  attributes :id, :email, :first_name, :last_name, :full_name, :phone,
             :referral_code, :status, :role, :created_at

  has_one :wallet, serializer: WalletSerializer
end
