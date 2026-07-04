# frozen_string_literal: true

class AffiliateNetwork < ApplicationRecord
  extend FriendlyId
  friendly_id :name, use: :slugged

  enum :network_type, {
    generic: 0,
    flipkart: 1,
    amazon: 2,
    myntra: 3,
    ajio: 4,
    cuelinks: 5,
    admitad: 6
  }

  has_many :stores, dependent: :nullify
  has_many :clicks, dependent: :nullify
  has_many :affiliate_conversions, dependent: :destroy

  validates :name, :slug, presence: true, uniqueness: true
  validates :affiliate_id, presence: true, if: -> { flipkart? || amazon? }

  scope :active, -> { where(active: true) }
  scope :ordered, -> { order(:name) }

  def self.ransackable_attributes(_auth_object = nil)
    %w[name slug network_type affiliate_id active]
  end

  def build_destination_url(store:, tracking_code:, user_id: nil, destination_path: nil)
    Affiliate::UrlBuilder.build(network: self, store: store, tracking_code: tracking_code, user_id: user_id,
                                destination_path: destination_path)
  end
end
