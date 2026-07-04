# frozen_string_literal: true

require "rails_helper"

RSpec.describe CashbackTransactionPolicy do
  let(:vendor) { create(:user, :vendor) }
  let(:employee) { create(:user, :employee) }
  let(:store) { create(:store, vendor: vendor) }
  let(:transaction) { create(:cashback_transaction, store: store) }

  describe "#confirm?" do
    it "allows employee to confirm pending transaction" do
      expect(described_class.new(employee, transaction).confirm?).to be true
    end

    it "denies vendor from confirming" do
      expect(described_class.new(vendor, transaction).confirm?).to be false
    end
  end

  describe "#show?" do
    it "allows vendor to view own store cashbacks" do
      expect(described_class.new(vendor, transaction).show?).to be true
    end
  end
end
