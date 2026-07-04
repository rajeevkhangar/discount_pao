# frozen_string_literal: true

class Withdrawal < ApplicationRecord
  enum :payment_method, { bank_transfer: 0, upi: 1, paypal: 2, amazon_gift_card: 3, flipkart_gift_card: 4 }
  enum :status, { pending: 0, processing: 1, completed: 2, failed: 3, cancelled: 4 }

  belongs_to :user
  has_many :wallet_transactions, as: :reference, dependent: :nullify

  validates :amount, numericality: { greater_than: 0 }
  validate :sufficient_wallet_balance, on: :create
  validate :minimum_withdrawal_amount, on: :create

  scope :recent, -> { order(created_at: :desc) }

  def self.ransackable_attributes(_auth_object = nil)
    %w[status amount payment_method]
  end

  def self.ransackable_associations(_auth_object = nil)
    %w[user]
  end

  def process!
    return false unless pending?

    transaction do
      update!(status: :processing)
      WalletService.debit_withdrawal!(self)
      update!(status: :completed, processed_at: Time.current)
    end
    true
  rescue StandardError
    update(status: :failed)
    false
  end

  private

  def sufficient_wallet_balance
    return unless user&.wallet

    if amount > user.wallet.available_balance
      errors.add(:amount, "exceeds available wallet balance")
    end
  end

  def minimum_withdrawal_amount
    return if amount.blank?

    if amount < ReferralService::MIN_WITHDRAWAL_AMOUNT
      errors.add(:amount, "must be at least ₹#{ReferralService::MIN_WITHDRAWAL_AMOUNT.to_i}")
    end
  end
end
