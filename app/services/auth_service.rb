# frozen_string_literal: true

class AuthService
  class AuthenticationError < StandardError; end

  def self.register(params)
    referrer = User.find_by(referral_code: params[:referral_code_used]) if params[:referral_code_used].present?

    user = User.new(
      email: params[:email],
      password: params[:password],
      password_confirmation: params[:password_confirmation],
      first_name: params[:first_name],
      last_name: params[:last_name],
      phone: params[:phone],
      referred_by_id: referrer&.id
    )

    raise AuthenticationError, user.errors.full_messages.join(", ") unless user.save

    ReferralService.grant_signup_bonus!(user)
    build_auth_response(user)
  end

  def self.login(email:, password:)
    user = User.find_by(email: email.to_s.downcase.strip)
    raise AuthenticationError, "Invalid email or password" unless user&.authenticate(password)
    raise AuthenticationError, "Account is suspended" if user.suspended?

    build_auth_response(user)
  end

  def self.build_auth_response(user)
    token = JsonWebToken.encode(user_id: user.id, role: user.role)
    { user: user, token: token }
  end

  private_class_method :build_auth_response
end
