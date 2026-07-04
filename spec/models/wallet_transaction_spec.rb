# frozen_string_literal: true

require "rails_helper"

RSpec.describe WalletTransaction do
  subject { build(:wallet_transaction) }

  describe "associations" do
    it { is_expected.to belong_to(:user) }
    it { is_expected.to belong_to(:wallet) }
    it { is_expected.to belong_to(:reference).optional }
  end

  describe "validations" do
    it { is_expected.to validate_numericality_of(:amount).is_greater_than(0) }
  end
end
