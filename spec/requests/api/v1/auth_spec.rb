# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Api::V1::Auth", type: :request do
  describe "POST /api/v1/auth/register" do
    let(:valid_params) do
      {
        email: "test@example.com",
        password: "password123",
        password_confirmation: "password123",
        first_name: "Test",
        last_name: "User"
      }
    end

    it "registers a new user" do
      post "/api/v1/auth/register", params: valid_params
      expect(response).to have_http_status(:created)
      expect(json_response["token"]).to be_present
      expect(json_response["user"]["email"]).to eq("test@example.com")
    end
  end

  describe "POST /api/v1/auth/login" do
    let!(:user) { create(:user, email: "login@example.com", password: "password123") }

    it "returns token for valid login" do
      post "/api/v1/auth/login", params: { email: "login@example.com", password: "password123" }
      expect(response).to have_http_status(:ok)
      expect(json_response["token"]).to be_present
    end

    it "returns unauthorized for invalid login" do
      post "/api/v1/auth/login", params: { email: "login@example.com", password: "wrong" }
      expect(response).to have_http_status(:unauthorized)
    end
  end

  describe "GET /api/v1/auth/me" do
    let(:user) { create(:user) }

    it "returns current user with valid token" do
      get "/api/v1/auth/me", headers: auth_headers(user)
      expect(response).to have_http_status(:ok)
      expect(json_response["email"]).to eq(user.email)
    end

    it "returns unauthorized without token" do
      get "/api/v1/auth/me"
      expect(response).to have_http_status(:unauthorized)
    end
  end

  def json_response
    JSON.parse(response.body)
  end
end
