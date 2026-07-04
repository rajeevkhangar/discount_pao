# frozen_string_literal: true

class User < ApplicationRecord
  include Roleable

  has_secure_password

  enum :status, { active: 0, suspended: 1, pending: 2 }

  belongs_to :referrer, class_name: "User", foreign_key: :referred_by_id, optional: true
  has_many :referrals, class_name: "User", foreign_key: :referred_by_id, dependent: :nullify
  has_one :wallet, dependent: :destroy
  has_many :clicks, dependent: :destroy
  has_many :cashback_transactions, dependent: :destroy
  has_many :wallet_transactions, dependent: :destroy
  has_many :withdrawals, dependent: :destroy
  has_many :support_tickets, dependent: :destroy
  has_many :assigned_tickets, class_name: "SupportTicket", foreign_key: :assigned_to_id, dependent: :nullify
  has_many :vendor_stores, class_name: "Store", foreign_key: :vendor_id, dependent: :nullify

  validates :email, presence: true, uniqueness: { case_sensitive: false },
                    format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :first_name, :last_name, :referral_code, presence: true
  validates :password, length: { minimum: 8 }, if: -> { password.present? }

  before_validation :normalize_email
  before_validation :generate_referral_code, on: :create

  after_create :create_wallet!

  def full_name
    "#{first_name} #{last_name}".strip
  end

  def self.ransackable_attributes(_auth_object = nil)
    %w[email first_name last_name status role referral_code]
  end

  def self.ransackable_associations(_auth_object = nil)
    %w[referrer referrals wallet vendor_stores]
  end

  private

  def normalize_email
    self.email = email.to_s.downcase.strip
  end

  def generate_referral_code
    return if referral_code.present?

    loop do
      self.referral_code = SecureRandom.alphanumeric(8).upcase
      break unless User.exists?(referral_code: referral_code)
    end
  end
end
