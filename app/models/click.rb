# frozen_string_literal: true

class Click < ApplicationRecord
  enum :status, { created: 0, redirected: 1, converted: 2, expired: 3 }

  belongs_to :user
  belongs_to :store
  belongs_to :offer, optional: true
  belongs_to :product, optional: true
  belongs_to :affiliate_network, optional: true
  has_one :cashback_transaction, dependent: :nullify
  has_many :affiliate_conversions, dependent: :destroy

  validates :affiliate_url, :clicked_at, :tracking_code, presence: true
  validates :tracking_code, uniqueness: true

  before_validation :generate_tracking_code, on: :create

  scope :recent, -> { order(clicked_at: :desc) }

  def redirect_path
    "/out/#{tracking_code}"
  end

  def mark_redirected!
    update!(status: :redirected, redirected_at: Time.current) unless redirected? || converted?
  end

  def mark_converted!
    update!(status: :converted, converted_at: Time.current) unless converted?
  end

  def self.ransackable_attributes(_auth_object = nil)
    %w[tracking_code status clicked_at redirected_at store_id user_id]
  end

  def self.ransackable_associations(_auth_object = nil)
    %w[user store offer affiliate_network]
  end

  private

  def generate_tracking_code
    return if tracking_code.present?

    loop do
      self.tracking_code = SecureRandom.alphanumeric(12).upcase
      break unless Click.exists?(tracking_code: tracking_code)
    end
  end
end
