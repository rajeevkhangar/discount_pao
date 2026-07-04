# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Affiliate redirect", type: :request do
  let(:user) { create(:user) }
  let(:network) { create(:affiliate_network, :flipkart) }
  let(:store) { create(:store, affiliate_network: network) }
  let!(:click) { ClickTrackingService.track!(user: user, store: store) }

  it "redirects to destination affiliate URL" do
    get affiliate_out_path(click.tracking_code)
    expect(response).to redirect_to(click.destination_url)
    expect(click.reload).to be_redirected
  end

  it "redirects to home for invalid tracking code" do
    get affiliate_out_path("INVALIDCODE1")
    expect(response).to redirect_to("/")
  end
end
