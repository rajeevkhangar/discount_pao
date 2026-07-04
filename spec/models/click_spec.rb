# frozen_string_literal: true

require "rails_helper"

RSpec.describe Click do
  subject { build(:click) }

  describe "associations" do
    it { is_expected.to belong_to(:user) }
    it { is_expected.to belong_to(:store) }
    it { is_expected.to belong_to(:offer).optional }
    it { is_expected.to have_one(:cashback_transaction).dependent(:nullify) }
  end

  describe "validations" do
    it { is_expected.to validate_presence_of(:affiliate_url) }
    it { is_expected.to validate_presence_of(:clicked_at) }
  end
end
