# frozen_string_literal: true

module JsonWebToken
  SECRET_KEY = Rails.application.credentials.secret_key_base ||
               ENV.fetch("JWT_SECRET_KEY", "discount_pao_jwt_secret_key_change_in_production")

  module_function

  def encode(payload, exp = 24.hours.from_now)
    payload[:exp] = exp.to_i
    JWT.encode(payload, SECRET_KEY, "HS256")
  end

  def decode(token)
    body = JWT.decode(token, SECRET_KEY, true, algorithm: "HS256")[0]
    HashWithIndifferentAccess.new(body)
  rescue JWT::DecodeError, JWT::ExpiredSignature
    nil
  end
end
