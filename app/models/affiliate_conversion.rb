# frozen_string_literal: true

class AffiliateConversion < ApplicationRecord
  enum :status, { pending: 0, matched: 1, rejected: 2, duplicate: 3 }

  belongs_to :click
  belongs_to :affiliate_network
  belongs_to :user
  belongs_to :store
  belongs_to :cashback_transaction, optional: true

  validates :order_amount, numericality: { greater_than_or_equal_to: 0 }

  scope :recent, -> { order(created_at: :desc) }

  def self.ransackable_attributes(_auth_object = nil)
    %w[external_order_id order_amount commission_amount status created_at]
  end

  def self.ransackable_associations(_auth_object = nil)
    %w[click affiliate_network user store]
  end
end
