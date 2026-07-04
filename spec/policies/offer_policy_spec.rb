# frozen_string_literal: true

require "rails_helper"

RSpec.describe OfferPolicy do
  let(:vendor) { create(:user, :vendor) }
  let(:other_vendor) { create(:user, :vendor) }
  let(:own_store) { create(:store, vendor: vendor) }
  let(:other_store) { create(:store, vendor: other_vendor) }
  let(:own_offer) { create(:offer, store: own_store) }
  let(:other_offer) { create(:offer, store: other_store) }

  describe "#update?" do
    it "allows vendor to update own offer" do
      expect(described_class.new(vendor, own_offer).update?).to be true
    end

    it "denies vendor updating another vendor offer" do
      expect(described_class.new(vendor, other_offer).update?).to be false
    end
  end

  describe "Scope" do
    before { own_offer && other_offer }

    it "scopes vendor offers to own stores" do
      scope = described_class::Scope.new(vendor, Offer).resolve
      expect(scope).to contain_exactly(own_offer)
    end
  end
end
