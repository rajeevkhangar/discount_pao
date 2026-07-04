# frozen_string_literal: true

module AdminAuthHelper
  def admin_login_as(user, password: "password123")
    post admin_login_path, params: { email: user.email, password: password }
  end
end

RSpec.configure do |config|
  config.include AdminAuthHelper, type: :request
end
