# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Api::V1::Clicks", type: :request do
  let(:user) { create(:user) }
  let(:store) { create(:store) }

  describe "POST /api/v1/clicks" do
    it "tracks a click" do
      post "/api/v1/clicks", params: { store_id: store.id }, headers: auth_headers(user)
      expect(response).to have_http_status(:created)
      expect(json_response["affiliate_url"]).to be_present
      expect(json_response["tracking_code"]).to be_present
      expect(json_response["redirect_url"]).to start_with("/out/")
    end

    it "requires authentication" do
      post "/api/v1/clicks", params: { store_id: store.id }
      expect(response).to have_http_status(:unauthorized)
    end
  end

  def json_response
    JSON.parse(response.body)
  end
end
