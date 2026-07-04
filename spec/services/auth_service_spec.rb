# frozen_string_literal: true

require "rails_helper"

RSpec.describe AuthService do
  describe ".register" do
    let(:params) do
      {
        email: "new@example.com",
        password: "password123",
        password_confirmation: "password123",
        first_name: "New",
        last_name: "User"
      }
    end

    it "creates a user and returns token" do
      result = described_class.register(params)
      expect(result[:user]).to be_persisted
      expect(result[:token]).to be_present
    end

    it "raises error for invalid data" do
      expect do
        described_class.register(params.merge(email: ""))
      end.to raise_error(AuthService::AuthenticationError)
    end

    it "links referrer when referral code is provided" do
      referrer = create(:user)
      result = described_class.register(params.merge(referral_code_used: referrer.referral_code))
      expect(result[:user].referrer).to eq(referrer)
    end
  end

  describe ".login" do
    let!(:user) { create(:user, email: "login@example.com", password: "password123") }

    it "returns user and token for valid credentials" do
      result = described_class.login(email: "login@example.com", password: "password123")
      expect(result[:user]).to eq(user)
      expect(result[:token]).to be_present
    end

    it "raises error for invalid credentials" do
      expect do
        described_class.login(email: "login@example.com", password: "wrong")
      end.to raise_error(AuthService::AuthenticationError, "Invalid email or password")
    end

    it "raises error for suspended user" do
      user.update!(status: :suspended)
      expect do
        described_class.login(email: "login@example.com", password: "password123")
      end.to raise_error(AuthService::AuthenticationError, "Account is suspended")
    end
  end
end
