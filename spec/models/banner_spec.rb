# frozen_string_literal: true

require "rails_helper"

RSpec.describe Banner do
  subject { build(:banner) }

  describe "validations" do
    it { is_expected.to validate_presence_of(:title) }
  end

  describe "scopes" do
    it "returns active banners in order" do
      active = create(:banner, active: true, position: 1)
      create(:banner, active: false)
      expect(Banner.active.ordered).to eq([active])
    end
  end
end
