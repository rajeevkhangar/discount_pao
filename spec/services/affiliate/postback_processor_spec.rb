# frozen_string_literal: true

require "rails_helper"

RSpec.describe Affiliate::PostbackProcessor do
  let(:network) { create(:affiliate_network, :flipkart) }
  let(:store) { create(:store, affiliate_network: network, cashback_rate: 5.0) }
  let(:user) { create(:user) }
  let!(:click) do
    ClickTrackingService.track!(user: user, store: store, request: nil)
  end

  it "creates pending conversion and cashback from postback" do
    conversion = described_class.process!(
      network: network,
      params: {
        secret: network.postback_secret,
        affExtParam1: click.tracking_code,
        order_id: "FK-ORDER-001",
        order_amount: 10_000
      }
    )

    expect(conversion).to be_pending
    expect(conversion.cashback_transaction).to be_pending
    expect(conversion.cashback_transaction.cashback_amount).to eq(500.0)
    expect(click.reload).to be_converted
  end

  it "rejects invalid postback secret" do
    expect {
      described_class.process!(
        network: network,
        params: { secret: "wrong", affExtParam1: click.tracking_code }
      )
    }.to raise_error(Affiliate::PostbackProcessor::PostbackError)
  end
end
