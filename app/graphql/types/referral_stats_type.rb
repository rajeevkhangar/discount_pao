# frozen_string_literal: true

module Types
  class ReferralStatsType < Types::BaseObject
    field :referral_code, String, null: false
    field :referral_link, String, null: false
    field :total_referrals, Integer, null: false
    field :referral_earnings, Float, null: false
    field :commission_rate, String, null: false
  end
end
