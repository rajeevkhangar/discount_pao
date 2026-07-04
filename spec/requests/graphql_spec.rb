# frozen_string_literal: true

require "rails_helper"

RSpec.describe "GraphQL API", type: :request do
  let(:customer) { create(:user, :customer) }
  let(:admin) { create(:user, :admin) }
  let(:headers) { { "CONTENT_TYPE" => "application/json" } }

  def gql(query, variables: {}, token: nil)
    h = headers.dup
    h["Authorization"] = "Bearer #{token}" if token
    post "/graphql", params: { query: query, variables: variables }.to_json, headers: h
    JSON.parse(response.body)
  end

  describe "categories query" do
    let!(:category) { create(:category) }

    it "returns active categories" do
      body = gql("{ categories { id name slug } }")
      expect(body["errors"]).to be_nil
      expect(body.dig("data", "categories").first["name"]).to eq(category.name)
    end
  end

  describe "login mutation" do
    let!(:user) { create(:user, :customer, email: "gql@test.com", password: "password123") }

    it "returns token and user" do
      body = gql(
        'mutation($email: String!, $password: String!) { login(email: $email, password: $password) { auth { token user { email role } } } }',
        variables: { email: "gql@test.com", password: "password123" }
      )
      expect(body["errors"]).to be_nil
      expect(body.dig("data", "login", "auth", "token")).to be_present
      expect(body.dig("data", "login", "auth", "user", "email")).to eq("gql@test.com")
    end
  end

  describe "me query" do
    it "requires authentication" do
      body = gql("{ me { email } }")
      expect(body.dig("data", "me")).to be_nil
    end

    it "returns current user when authenticated" do
      token = JsonWebToken.encode(user_id: customer.id, role: customer.role)
      body = gql("{ me { email role } }", token: token)
      expect(body.dig("data", "me", "email")).to eq(customer.email)
    end
  end

  describe "admin_stats query" do
    it "denies customers" do
      token = JsonWebToken.encode(user_id: customer.id, role: customer.role)
      body = gql("{ adminStats { storesCount } }", token: token)
      expect(body["errors"].first["message"]).to eq("Staff access required")
    end

    it "returns stats for admin" do
      token = JsonWebToken.encode(user_id: admin.id, role: admin.role)
      body = gql("{ adminStats { storesCount pendingCashbacks } }", token: token)
      expect(body["errors"]).to be_nil
      expect(body.dig("data", "adminStats", "storesCount")).to be_a(Integer)
    end
  end
end
