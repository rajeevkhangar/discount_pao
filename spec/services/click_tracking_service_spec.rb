# frozen_string_literal: true

require "rails_helper"

RSpec.describe ClickTrackingService do
  let(:user) { create(:user) }
  let(:store) { create(:store) }

  describe ".track!" do
    it "creates a click with tracking code and redirect path" do
      click = described_class.track!(user: user, store: store)
      expect(click).to be_persisted
      expect(click.tracking_code).to be_present
      expect(click.destination_url).to be_present
      expect(click.redirect_path).to eq("/out/#{click.tracking_code}")
      expect(click.clicked_at).to be_present
    end

    it "associates offer when provided" do
      offer = create(:offer, store: store)
      click = described_class.track!(user: user, store: store, offer: offer)
      expect(click.offer).to eq(offer)
    end
  end
end
