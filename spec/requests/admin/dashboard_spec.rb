# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Admin Panel", type: :request do
  let!(:admin) { create(:user, :admin, email: "admin@test.com", password: "password123") }

  describe "authentication" do
    it "redirects to login when not authenticated" do
      get admin_root_path
      expect(response).to redirect_to(admin_login_path)
    end

    it "logs in admin user" do
      post admin_login_path, params: { email: "admin@test.com", password: "password123" }
      expect(response).to redirect_to(admin_root_path)
    end

    it "rejects customer users" do
      create(:user, :customer, email: "user@test.com", password: "password123")
      post admin_login_path, params: { email: "user@test.com", password: "password123" }
      expect(response).to have_http_status(:unprocessable_entity)
    end
  end

  describe "authenticated admin" do
    before do
      post admin_login_path, params: { email: "admin@test.com", password: "password123" }
    end

    it "shows dashboard" do
      get admin_root_path
      expect(response).to have_http_status(:ok)
      expect(response.body).to include("Dashboard")
    end

    it "lists stores" do
      create(:store)
      get admin_stores_path
      expect(response).to have_http_status(:ok)
    end

    it "lists categories" do
      create(:category)
      get admin_categories_path
      expect(response).to have_http_status(:ok)
    end

    it "lists users" do
      get admin_users_path
      expect(response).to have_http_status(:ok)
    end

    it "logs out" do
      delete admin_logout_path
      expect(response).to redirect_to(admin_login_path)
    end
  end
end
