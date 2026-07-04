# frozen_string_literal: true

require "rails_helper"

RSpec.describe Affiliate::UrlBuilder do
  let(:flipkart) { create(:affiliate_network, :flipkart) }
  let(:amazon) { create(:affiliate_network, :amazon) }
  let(:store) { create(:store, website_url: "https://www.flipkart.com/mobiles") }

  it "builds Flipkart affiliate URL with affid and tracking code" do
    url = described_class.build(network: flipkart, store: store, tracking_code: "ABC123")
    expect(url).to include("affid=testaffid")
    expect(url).to include("affExtParam1=ABC123")
    expect(url).to include("flipkart.com")
  end

  it "builds Amazon affiliate URL with tag and ascsubtag" do
    amazon_store = create(:store, website_url: "https://www.amazon.in/dp/B123")
    url = described_class.build(network: amazon, store: amazon_store, tracking_code: "XYZ789")
    expect(url).to include("tag=testtag-21")
    expect(url).to include("ascsubtag=XYZ789")
  end
end
