# frozen_string_literal: true

require "rails_helper"

RSpec.describe JsonWebToken do
  describe ".encode and .decode" do
    let(:payload) { { user_id: 1, role: "user" } }

    it "encodes and decodes a payload" do
      token = described_class.encode(payload)
      decoded = described_class.decode(token)
      expect(decoded[:user_id]).to eq(1)
      expect(decoded[:role]).to eq("user")
    end

    it "returns nil for invalid token" do
      expect(described_class.decode("invalid.token.here")).to be_nil
    end

    it "returns nil for expired token" do
      token = described_class.encode(payload, 1.hour.ago)
      expect(described_class.decode(token)).to be_nil
    end
  end
end
