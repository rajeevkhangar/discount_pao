# frozen_string_literal: true

require "rails_helper"

RSpec.describe CashbackTransaction do
  subject { build(:cashback_transaction) }

  describe "associations" do
    it { is_expected.to belong_to(:user) }
    it { is_expected.to belong_to(:store) }
    it { is_expected.to belong_to(:click).optional }
    it { is_expected.to have_many(:wallet_transactions).dependent(:nullify) }
  end

  describe "validations" do
    it { is_expected.to validate_numericality_of(:order_amount).is_greater_than_or_equal_to(0) }
    it { is_expected.to validate_numericality_of(:cashback_amount).is_greater_than_or_equal_to(0) }
  end

  describe "#confirm!" do
    let(:user) { create(:user) }
    let(:store) { create(:store) }
    let(:transaction) { create(:cashback_transaction, user: user, store: store, cashback_amount: 75.0) }

    it "confirms pending transaction and credits wallet" do
      expect(transaction.confirm!).to be true
      expect(transaction.reload).to be_confirmed
      expect(user.wallet.reload.balance).to eq(75.0)
    end

    it "returns false for already confirmed transaction" do
      transaction.update!(status: :confirmed, confirmed_at: Time.current)
      expect(transaction.confirm!).to be false
    end
  end
end
