# frozen_string_literal: true

class CashbackTransaction < ApplicationRecord
  enum :status, { pending: 0, confirmed: 1, rejected: 2, cancelled: 3 }

  belongs_to :user
  belongs_to :store
  belongs_to :click, optional: true
  has_many :wallet_transactions, as: :reference, dependent: :nullify

  validates :order_amount, :cashback_amount, numericality: { greater_than_or_equal_to: 0 }

  scope :recent, -> { order(created_at: :desc) }

  def self.ransackable_attributes(_auth_object = nil)
    %w[status cashback_amount order_amount external_order_id]
  end

  def self.ransackable_associations(_auth_object = nil)
    %w[user store]
  end

  def confirm!
    return false unless pending?

    transaction do
      update!(status: :confirmed, confirmed_at: Time.current)
      WalletService.credit_cashback!(self)
    end
    true
  end
end
