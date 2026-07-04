# frozen_string_literal: true

class Wallet < ApplicationRecord
  belongs_to :user
  has_many :wallet_transactions, dependent: :destroy

  validates :balance, :pending_balance, :total_earned, :total_withdrawn,
            numericality: { greater_than_or_equal_to: 0 }

  def available_balance
    balance - pending_balance
  end
end
