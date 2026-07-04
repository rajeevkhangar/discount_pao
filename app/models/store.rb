# frozen_string_literal: true

class Store < ApplicationRecord
  extend FriendlyId
  friendly_id :name, use: :slugged

  belongs_to :category
  belongs_to :vendor, class_name: "User", optional: true
  belongs_to :affiliate_network, optional: true
  has_many :offers, dependent: :destroy
  has_many :clicks, dependent: :destroy
  has_many :cashback_transactions, dependent: :destroy

  validates :name, presence: true, uniqueness: true
  validates :slug, presence: true, uniqueness: true
  validates :cashback_rate, numericality: { greater_than_or_equal_to: 0 }

  scope :active, -> { where(active: true) }
  scope :featured, -> { where(featured: true) }
  scope :ordered, -> { order(position: :asc, name: :asc) }

  def self.ransackable_attributes(_auth_object = nil)
    %w[name description slug cashback_rate active featured category_id vendor_id affiliate_network_id]
  end

  def self.ransackable_associations(_auth_object = nil)
    %w[category vendor affiliate_network]
  end

  # Legacy helper — prefer Affiliate::UrlBuilder via ClickTrackingService
  def generate_affiliate_url(user_id:, click_id: nil, tracking_code: nil)
    code = tracking_code || click_id
    if affiliate_network.present? && code.present?
      return affiliate_network.build_destination_url(store: self, tracking_code: code.to_s, user_id: user_id)
    end

    template = affiliate_url_template.presence || website_url
    return website_url if template.blank?

    url = template.gsub("{user_id}", user_id.to_s)
    url = url.gsub("{click_id}", click_id.to_s) if click_id
    url = url.gsub("{tracking_code}", code.to_s) if code
    url.gsub("{affiliate_id}", affiliate_network&.affiliate_id.to_s)
  end

  def resolved_affiliate_network
    affiliate_network || AffiliateNetwork.active.find_by(network_type: inferred_network_type)
  end

  private

  def inferred_network_type
    domain = website_url.to_s.downcase
    return :flipkart if domain.include?("flipkart")
    return :amazon if domain.include?("amazon")
    return :myntra if domain.include?("myntra")
    return :ajio if domain.include?("ajio")

    :generic
  end
end
