# frozen_string_literal: true

require "rails_helper"

RSpec.describe WalletService do
  let(:user) { create(:user) }
  let(:store) { create(:store) }

  describe ".credit_cashback!" do
    it "credits wallet and creates transaction" do
      cashback = create(:cashback_transaction, user: user, store: store, cashback_amount: 100)
      described_class.credit_cashback!(cashback)

      expect(user.wallet.reload.balance).to eq(100)
      expect(user.wallet_transactions.count).to eq(1)
    end
  end

  describe ".debit_withdrawal!" do
    before { user.wallet.update!(balance: 500) }

    it "debits wallet for withdrawal" do
      withdrawal = create(:withdrawal, user: user, amount: 300)
      described_class.debit_withdrawal!(withdrawal)

      expect(user.wallet.reload.balance).to eq(200)
      expect(user.wallet.total_withdrawn).to eq(300)
    end

    it "raises error when balance is insufficient" do
      withdrawal = build(:withdrawal, user: user, amount: 600)
      withdrawal.save(validate: false)
      expect do
        described_class.debit_withdrawal!(withdrawal)
      end.to raise_error(WalletService::InsufficientBalanceError)
    end
  end
end
