# frozen_string_literal: true

require "rails_helper"

RSpec.describe RolePermissions do
  let(:admin) { build(:user, :admin) }
  let(:employee) { build(:user, :employee) }
  let(:vendor) { build(:user, :vendor) }
  let(:customer) { build(:user, :customer) }

  describe ".can?" do
    it "grants admin full store management" do
      expect(described_class.can?(admin, :stores, :destroy)).to be true
    end

    it "allows employee to read stores but not destroy" do
      expect(described_class.can?(employee, :stores, :read)).to be true
      expect(described_class.can?(employee, :stores, :destroy)).to be false
    end

    it "allows vendor to manage own offers" do
      expect(described_class.can?(vendor, :offers, :update)).to be true
    end

    it "denies customer panel access" do
      expect(described_class.can?(customer, :stores, :read)).to be false
    end

    it "allows employee to process withdrawals" do
      expect(described_class.can?(employee, :withdrawals, :process)).to be true
    end
  end

  describe ".module_access?" do
    it "includes reports for admin and employee" do
      expect(described_class.module_access?(admin, :reports)).to be true
      expect(described_class.module_access?(employee, :reports)).to be true
    end

    it "excludes reports for vendor" do
      expect(described_class.module_access?(vendor, :reports)).to be false
    end

    it "includes dashboard for vendor" do
      expect(described_class.module_access?(vendor, :dashboard)).to be true
    end

    it "denies all modules for customer" do
      expect(described_class.module_access?(customer, :dashboard)).to be false
    end
  end
end
