# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Api::V1::Wallets", type: :request do
  let(:user) { create(:user) }

  describe "GET /api/v1/wallet" do
    it "returns user wallet" do
      get "/api/v1/wallet", headers: auth_headers(user)
      expect(response).to have_http_status(:ok)
      expect(json_response["balance"]).to eq("0.0")
    end
  end

  def json_response
    JSON.parse(response.body)
  end
end
