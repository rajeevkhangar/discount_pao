# frozen_string_literal: true

require "rails_helper"

RSpec.describe StorePolicy do
  let(:category) { create(:category) }
  let(:vendor) { create(:user, :vendor) }
  let(:other_vendor) { create(:user, :vendor) }
  let(:admin) { create(:user, :admin) }
  let(:employee) { create(:user, :employee) }
  let(:customer) { create(:user, :customer) }
  let(:own_store) { create(:store, category: category, vendor: vendor) }
  let(:other_store) { create(:store, category: category, vendor: other_vendor) }

  describe "#index?" do
    it "allows admin, employee, and vendor" do
      expect(described_class.new(admin, Store).index?).to be true
      expect(described_class.new(employee, Store).index?).to be true
      expect(described_class.new(vendor, Store).index?).to be true
    end

    it "denies customer" do
      expect(described_class.new(customer, Store).index?).to be false
    end
  end

  describe "#show?" do
    it "allows vendor to view own store" do
      expect(described_class.new(vendor, own_store).show?).to be true
    end

    it "denies vendor viewing another vendor store" do
      expect(described_class.new(vendor, other_store).show?).to be false
    end
  end

  describe "#update?" do
    it "allows admin to update any store" do
      expect(described_class.new(admin, other_store).update?).to be true
    end

    it "allows vendor to update own store" do
      expect(described_class.new(vendor, own_store).update?).to be true
    end

    it "denies vendor updating another store" do
      expect(described_class.new(vendor, other_store).update?).to be false
    end
  end

  describe "#destroy?" do
    it "allows only admin" do
      expect(described_class.new(admin, own_store).destroy?).to be true
      expect(described_class.new(employee, own_store).destroy?).to be false
      expect(described_class.new(vendor, own_store).destroy?).to be false
    end
  end

  describe "Scope" do
    before do
      own_store
      other_store
    end

    it "returns all stores for admin" do
      scope = described_class::Scope.new(admin, Store).resolve
      expect(scope).to contain_exactly(own_store, other_store)
    end

    it "scopes vendor to own stores" do
      scope = described_class::Scope.new(vendor, Store).resolve
      expect(scope).to contain_exactly(own_store)
    end
  end
end
