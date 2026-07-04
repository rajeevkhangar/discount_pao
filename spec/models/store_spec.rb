# frozen_string_literal: true

require "rails_helper"

RSpec.describe Store do
  subject { build(:store) }

  describe "associations" do
    it { is_expected.to belong_to(:category) }
    it { is_expected.to have_many(:offers).dependent(:destroy) }
    it { is_expected.to have_many(:clicks).dependent(:destroy) }
    it { is_expected.to have_many(:cashback_transactions).dependent(:destroy) }
  end

  describe "validations" do
    it { is_expected.to validate_presence_of(:name) }
    it { is_expected.to validate_numericality_of(:cashback_rate).is_greater_than_or_equal_to(0) }

    it "generates slug from name" do
      store = create(:store, name: "Test Store", slug: nil)
      expect(store.slug).to be_present
      expect(store.slug).to include("test")
    end
  end

  describe "#generate_affiliate_url" do
    let(:store) { build(:store, affiliate_url_template: "https://shop.com?uid={user_id}&cid={click_id}") }

    it "substitutes user_id and click_id in template" do
      url = store.generate_affiliate_url(user_id: 42, click_id: 99)
      expect(url).to eq("https://shop.com?uid=42&cid=99")
    end

    it "falls back to website_url when template is blank" do
      store.affiliate_url_template = nil
      expect(store.generate_affiliate_url(user_id: 1)).to eq(store.website_url)
    end
  end
end
