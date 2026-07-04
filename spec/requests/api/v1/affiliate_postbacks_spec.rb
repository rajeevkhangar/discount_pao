# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Api::V1::Affiliate::Postbacks", type: :request do
  let(:network) { create(:affiliate_network, :amazon) }
  let(:store) { create(:store, affiliate_network: network, cashback_rate: 4.0) }
  let(:user) { create(:user) }
  let!(:click) { ClickTrackingService.track!(user: user, store: store) }

  it "accepts affiliate postback and creates conversion" do
    post "/api/v1/affiliate/postback/#{network.slug}", params: {
      secret: network.postback_secret,
      ascsubtag: click.tracking_code,
      order_id: "AMZ-999",
      order_amount: 5000
    }

    expect(response).to have_http_status(:ok)
    json = JSON.parse(response.body)
    expect(json["conversion_id"]).to be_present
    expect(AffiliateConversion.count).to eq(1)
  end
end
