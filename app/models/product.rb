# frozen_string_literal: true

class Product < ApplicationRecord
  extend FriendlyId
  friendly_id :slug_candidates, use: :slugged

  belongs_to :category
  has_many :product_offers, dependent: :destroy
  has_many :stores, through: :product_offers
  has_many :clicks, dependent: :nullify

  validates :name, :sku, presence: true
  validates :slug, :sku, uniqueness: true

  scope :active, -> { where(active: true) }
  scope :featured, -> { where(featured: true) }
  scope :ordered, -> { order(position: :asc, name: :asc) }

  def self.ransackable_attributes(_auth_object = nil)
    %w[name brand description slug sku product_type subcategory active featured category_id product_group_key]
  end

  def self.ransackable_associations(_auth_object = nil)
    %w[category product_offers stores]
  end

  def variants
    return [] if product_group_key.blank?

    self.class.active
        .where(product_group_key: product_group_key)
        .where.not(id: id)
        .ordered
  end

  def best_offer
    product_offers.active.includes(:store).select(&:in_stock?).min_by(&:effective_price)
  end

  def lowest_price
    best_offer&.effective_price
  end

  private

  def slug_candidates
    [
      [name, variant_value].compact.join("-"),
      [name, sku].compact.join("-"),
      sku
    ]
  end
end
