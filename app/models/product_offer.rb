# frozen_string_literal: true

class ProductOffer < ApplicationRecord
  belongs_to :product
  belongs_to :store

  validates :price, numericality: { greater_than: 0 }
  validates :store_id, uniqueness: { scope: :product_id }

  scope :active, -> { where(active: true) }
  scope :in_stock, -> { where(in_stock: true) }
  scope :ordered, -> { order(position: :asc, price: :asc) }

  before_save :touch_price_updated_at, if: :price_changed?

  def cashback_amount
    (price * store.cashback_rate / 100.0).round
  end

  def effective_price
    price - cashback_amount
  end

  def discount_percentage
    return nil if original_price.blank? || original_price <= price

    ((original_price - price) / original_price * 100).round
  end

  private

  def touch_price_updated_at
    self.price_updated_at = Time.current
  end
end
