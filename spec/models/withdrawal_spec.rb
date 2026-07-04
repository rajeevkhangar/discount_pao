# frozen_string_literal: true

require "rails_helper"

RSpec.describe Withdrawal do
  subject { build(:withdrawal) }

  describe "associations" do
    it { is_expected.to belong_to(:user) }
    it { is_expected.to have_many(:wallet_transactions).dependent(:nullify) }
  end

  describe "validations" do
    it { is_expected.to validate_numericality_of(:amount).is_greater_than(0) }

    it "validates sufficient wallet balance" do
      user = create(:user)
      user.wallet.update!(balance: 50)
      withdrawal = build(:withdrawal, user: user, amount: 300)
      expect(withdrawal).not_to be_valid
      expect(withdrawal.errors[:amount]).to include("exceeds available wallet balance")
    end

    it "validates minimum withdrawal amount" do
      user = create(:user)
      user.wallet.update!(balance: 500)
      withdrawal = build(:withdrawal, user: user, amount: 100)
      expect(withdrawal).not_to be_valid
      expect(withdrawal.errors[:amount]).to include("must be at least ₹250")
    end
  end

  describe "#process!" do
    let(:user) { create(:user) }

    before { user.wallet.update!(balance: 500) }

    it "processes withdrawal and debits wallet" do
      withdrawal = create(:withdrawal, user: user, amount: 300)
      expect(withdrawal.process!).to be true
      expect(withdrawal.reload).to be_completed
      expect(user.wallet.reload.balance).to eq(200)
    end
  end
end
