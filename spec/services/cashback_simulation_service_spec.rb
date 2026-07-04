# frozen_string_literal: true

require "rails_helper"

RSpec.describe CashbackSimulationService do
  let(:user) { create(:user) }
  let(:store) { create(:store, cashback_rate: 5.0) }
  let(:click) { create(:click, user: user, store: store) }

  describe ".simulate_purchase!" do
    it "creates pending cashback transaction" do
      tx = described_class.simulate_purchase!(click: click, order_amount: 1000)
      expect(tx).to be_persisted
      expect(tx.cashback_amount).to eq(50.0)
      expect(tx).to be_pending
    end
  end

  describe ".confirm_purchase!" do
    it "confirms cashback and credits wallet" do
      tx = described_class.simulate_purchase!(click: click, order_amount: 1000)
      expect(described_class.confirm_purchase!(tx)).to be true
      expect(user.wallet.reload.balance).to eq(50.0)
    end
  end
end
