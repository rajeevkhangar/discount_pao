# frozen_string_literal: true

require "rails_helper"

RSpec.describe ReferralService do
  describe ".grant_signup_bonus!" do
    let(:user) { create(:user) }

    it "adds pending signup bonus to wallet" do
      described_class.grant_signup_bonus!(user)
      expect(user.wallet.reload.pending_balance).to eq(30.0)
    end
  end

  describe ".credit_referral_commission!" do
    let(:referrer) { create(:user) }
    let(:user) { create(:user, referrer: referrer) }
    let(:store) { create(:store) }
    let(:transaction) { create(:cashback_transaction, user: user, store: store, cashback_amount: 100.0, status: :confirmed) }

    it "credits 10% commission to referrer" do
      described_class.credit_referral_commission!(transaction)
      expect(referrer.wallet.reload.balance).to eq(10.0)
    end
  end

  describe ".stats_for" do
    let(:user) { create(:user) }

    it "returns referral stats" do
      stats = described_class.stats_for(user)
      expect(stats[:referral_code]).to eq(user.referral_code)
      expect(stats[:commission_rate]).to eq("10%")
    end
  end
end
