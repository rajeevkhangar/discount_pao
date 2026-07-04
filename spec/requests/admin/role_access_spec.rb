# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Admin role-based access", type: :request do
  let!(:admin) { create(:user, :admin, email: "admin@test.com") }
  let!(:employee) { create(:user, :employee, email: "employee@test.com") }
  let!(:vendor) { create(:user, :vendor, email: "vendor@test.com") }
  let!(:customer) { create(:user, :customer, email: "customer@test.com") }
  let!(:vendor_store) { create(:store, vendor: vendor) }
  let!(:other_store) { create(:store) }

  describe "login access" do
    it "allows admin login" do
      admin_login_as(admin)
      expect(response).to redirect_to(admin_root_path)
    end

    it "allows employee login" do
      admin_login_as(employee)
      expect(response).to redirect_to(admin_root_path)
    end

    it "allows vendor login" do
      admin_login_as(vendor)
      expect(response).to redirect_to(admin_root_path)
    end

    it "rejects customer login" do
      admin_login_as(customer)
      expect(response).to have_http_status(:unprocessable_entity)
    end
  end

  describe "admin access" do
    before { admin_login_as(admin) }

    it "accesses all modules" do
      get admin_root_path
      expect(response).to have_http_status(:ok)

      get admin_reports_path
      expect(response).to have_http_status(:ok)

      get admin_settings_path
      expect(response).to have_http_status(:ok)

      get admin_users_path
      expect(response).to have_http_status(:ok)
    end

    it "can create categories" do
      get new_admin_category_path
      expect(response).to have_http_status(:ok)
    end
  end

  describe "employee access" do
    before { admin_login_as(employee) }

    it "accesses dashboard and reports" do
      get admin_root_path
      expect(response).to have_http_status(:ok)

      get admin_reports_path
      expect(response).to have_http_status(:ok)
    end

    it "can view stores but not create" do
      get admin_stores_path
      expect(response).to have_http_status(:ok)

      get new_admin_store_path
      expect(response).to redirect_to(admin_root_path)
    end

    it "cannot access settings" do
      get admin_settings_path
      expect(response).to redirect_to(admin_root_path)
    end

    it "can manage withdrawals" do
      user = create(:user)
      user.wallet.update!(balance: 500)
      withdrawal = create(:withdrawal, user: user, amount: 300)
      get admin_withdrawals_path
      expect(response).to have_http_status(:ok)

      post process_withdrawal_admin_withdrawal_path(withdrawal)
      expect(response).to redirect_to(admin_withdrawals_path)
    end
  end

  describe "vendor access" do
    before { admin_login_as(vendor) }

    it "accesses dashboard" do
      get admin_root_path
      expect(response).to have_http_status(:ok)
    end

    it "sees only own stores" do
      get admin_stores_path
      expect(response).to have_http_status(:ok)
      expect(response.body).to include(vendor_store.name)
      expect(response.body).not_to include(other_store.name)
    end

    it "cannot access users or reports" do
      get admin_users_path
      expect(response).to redirect_to(admin_root_path)

      get admin_reports_path
      expect(response).to redirect_to(admin_root_path)
    end

    it "can view own store clicks" do
      create(:click, store: vendor_store)
      create(:click, store: other_store)

      get admin_clicks_path
      expect(response).to have_http_status(:ok)
      expect(response.body).to include(vendor_store.name)
      expect(response.body).not_to include(other_store.name)
    end

    it "cannot create banners" do
      get new_admin_banner_path
      expect(response).to redirect_to(admin_root_path)
    end
  end
end
