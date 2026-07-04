# frozen_string_literal: true

class Offer < ApplicationRecord
  enum :offer_type, { cashback: 0, coupon: 1, deal: 2 }

  belongs_to :store
  has_many :clicks, dependent: :nullify

  validates :title, presence: true
  validates :cashback_percentage, numericality: { greater_than_or_equal_to: 0 }

  scope :active, -> { where(active: true) }
  scope :featured, -> { where(featured: true) }
  scope :current, lambda {
    where("start_date IS NULL OR start_date <= ?", Time.current)
      .where("end_date IS NULL OR end_date >= ?", Time.current)
  }

  def self.ransackable_attributes(_auth_object = nil)
    %w[title description coupon_code cashback_percentage offer_type active featured]
  end

  def self.ransackable_associations(_auth_object = nil)
    %w[store]
  end

  def currently_active?
    active? && (start_date.nil? || start_date <= Time.current) &&
      (end_date.nil? || end_date >= Time.current)
  end
end
