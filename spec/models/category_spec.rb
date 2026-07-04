# frozen_string_literal: true

require "rails_helper"

RSpec.describe Category do
  subject { build(:category) }

  describe "associations" do
    it { is_expected.to have_many(:stores).dependent(:destroy) }
  end

  describe "validations" do
    it { is_expected.to validate_presence_of(:name) }
    it { is_expected.to validate_uniqueness_of(:name) }
  end

  describe "scopes" do
    it "returns only active categories" do
      active = create(:category, active: true)
      create(:category, active: false)
      expect(Category.active).to contain_exactly(active)
    end
  end
end
