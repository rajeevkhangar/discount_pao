# frozen_string_literal: true

require "rails_helper"

RSpec.describe User, "roles" do
  it "defines customer as default role" do
    user = create(:user)
    expect(user).to be_customer
    expect(user).not_to be_panel_access
  end

  it "identifies staff roles" do
    expect(build(:user, :admin)).to be_staff
    expect(build(:user, :employee)).to be_staff
    expect(build(:user, :vendor)).to be_staff
  end

  it "provides legacy user? alias" do
    expect(build(:user, :customer).user?).to be true
  end
end
