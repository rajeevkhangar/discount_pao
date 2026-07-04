# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Api::V1::Stores", type: :request do
  let!(:store) { create(:store) }

  describe "GET /api/v1/stores" do
    it "returns list of stores" do
      get "/api/v1/stores"
      expect(response).to have_http_status(:ok)
      expect(json_response.length).to eq(1)
    end
  end

  describe "GET /api/v1/stores/:id" do
    it "returns store details" do
      get "/api/v1/stores/#{store.slug}"
      expect(response).to have_http_status(:ok)
      expect(json_response["name"]).to eq(store.name)
    end
  end

  def json_response
    body = JSON.parse(response.body)
    body.is_a?(Array) ? body : body
  end
end
