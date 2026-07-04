# frozen_string_literal: true

require "rails_helper"

RSpec.describe Offer do
  subject { build(:offer) }

  describe "associations" do
    it { is_expected.to belong_to(:store) }
    it { is_expected.to have_many(:clicks).dependent(:nullify) }
  end

  describe "validations" do
    it { is_expected.to validate_presence_of(:title) }
    it { is_expected.to validate_numericality_of(:cashback_percentage).is_greater_than_or_equal_to(0) }
  end

  describe "#currently_active?" do
    it "returns true for active offer within date range" do
      offer = build(:offer, active: true, start_date: 1.day.ago, end_date: 1.day.from_now)
      expect(offer.currently_active?).to be true
    end

    it "returns false for expired offer" do
      offer = build(:offer, active: true, start_date: 2.days.ago, end_date: 1.day.ago)
      expect(offer.currently_active?).to be false
    end
  end
end
