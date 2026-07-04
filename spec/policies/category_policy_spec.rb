# frozen_string_literal: true

require "rails_helper"

RSpec.describe CategoryPolicy do
  let(:admin) { create(:user, :admin) }
  let(:employee) { create(:user, :employee) }
  let(:vendor) { create(:user, :vendor) }
  let(:category) { create(:category) }

  describe "#create?" do
    it "allows admin only" do
      expect(described_class.new(admin, Category).create?).to be true
      expect(described_class.new(employee, Category).create?).to be false
      expect(described_class.new(vendor, Category).create?).to be false
    end
  end

  describe "#index?" do
    it "allows admin and employee" do
      expect(described_class.new(admin, category).index?).to be true
      expect(described_class.new(employee, category).index?).to be true
    end

    it "denies vendor" do
      expect(described_class.new(vendor, category).index?).to be false
    end
  end
end
