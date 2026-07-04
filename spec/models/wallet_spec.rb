# frozen_string_literal: true

require "rails_helper"

RSpec.describe Wallet do
  subject { build(:wallet) }

  describe "associations" do
    it { is_expected.to belong_to(:user) }
    it { is_expected.to have_many(:wallet_transactions).dependent(:destroy) }
  end

  describe "validations" do
    it { is_expected.to validate_numericality_of(:balance).is_greater_than_or_equal_to(0) }
    it { is_expected.to validate_numericality_of(:pending_balance).is_greater_than_or_equal_to(0) }
  end

  describe "#available_balance" do
    it "returns balance minus pending balance" do
      wallet = build(:wallet, balance: 500, pending_balance: 100)
      expect(wallet.available_balance).to eq(400)
    end
  end
end
