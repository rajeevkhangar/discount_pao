# frozen_string_literal: true

class Click < ApplicationRecord
  belongs_to :user
  belongs_to :store
  belongs_to :offer, optional: true
  has_one :cashback_transaction, dependent: :nullify

  validates :affiliate_url, :clicked_at, presence: true

  scope :recent, -> { order(clicked_at: :desc) }
end
