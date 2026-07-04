# frozen_string_literal: true

class WalletTransaction < ApplicationRecord
  enum :transaction_type, { credit: 0, debit: 1 }
  enum :status, { pending: 0, confirmed: 1, cancelled: 2 }

  belongs_to :user
  belongs_to :wallet
  belongs_to :reference, polymorphic: true, optional: true

  validates :amount, numericality: { greater_than: 0 }

  scope :recent, -> { order(created_at: :desc) }
end
