# frozen_string_literal: true

require "rails_helper"

RSpec.describe User do
  subject { build(:user) }

  describe "associations" do
    it { is_expected.to belong_to(:referrer).class_name("User").with_foreign_key(:referred_by_id).optional }
    it { is_expected.to have_many(:referrals).class_name("User").with_foreign_key(:referred_by_id) }
    it { is_expected.to have_one(:wallet).dependent(:destroy) }
    it { is_expected.to have_many(:clicks).dependent(:destroy) }
    it { is_expected.to have_many(:cashback_transactions).dependent(:destroy) }
    it { is_expected.to have_many(:wallet_transactions).dependent(:destroy) }
    it { is_expected.to have_many(:withdrawals).dependent(:destroy) }
  end

  describe "validations" do
    it { is_expected.to validate_presence_of(:email) }
    it { is_expected.to validate_presence_of(:first_name) }
    it { is_expected.to validate_presence_of(:last_name) }

    it "validates email uniqueness case insensitively" do
      create(:user, email: "unique@example.com")
      duplicate = build(:user, email: "UNIQUE@example.com")
      expect(duplicate).not_to be_valid
    end

    it "validates referral_code presence after save" do
      user = create(:user)
      expect(user.referral_code).to be_present
    end
  end

  describe "callbacks" do
    it "creates a wallet after user creation" do
      user = create(:user)
      expect(user.wallet).to be_present
    end

    it "generates referral code on create" do
      user = create(:user, referral_code: nil)
      expect(user.referral_code).to be_present
    end

    it "normalizes email to lowercase" do
      user = create(:user, email: "Test@Example.COM")
      expect(user.email).to eq("test@example.com")
    end
  end

  describe "#full_name" do
    it "returns combined first and last name" do
      user = build(:user, first_name: "John", last_name: "Doe")
      expect(user.full_name).to eq("John Doe")
    end
  end
end
