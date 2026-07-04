# frozen_string_literal: true

class Store < ApplicationRecord
  extend FriendlyId
  friendly_id :name, use: :slugged

  belongs_to :category
  belongs_to :vendor, class_name: "User", optional: true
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
    %w[name description slug cashback_rate active featured category_id vendor_id]
  end

  def self.ransackable_associations(_auth_object = nil)
    %w[category vendor]
  end

  def generate_affiliate_url(user_id:, click_id: nil)
    template = affiliate_url_template.presence || website_url
    return website_url if template.blank?

    url = template.gsub("{user_id}", user_id.to_s)
    url = url.gsub("{click_id}", click_id.to_s) if click_id
    url
  end
end
