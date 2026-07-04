# frozen_string_literal: true

module Api
  module V1
    class AuthController < ApplicationController
      def register
        result = AuthService.register(auth_params)
        render json: {
          user: UserSerializer.new(result[:user]).as_json,
          token: result[:token]
        }, status: :created
      end

      def login
        result = AuthService.login(email: params[:email], password: params[:password])
        render json: {
          user: UserSerializer.new(result[:user]).as_json,
          token: result[:token]
        }
      end

      def me
        return unless authenticate!

        render json: UserSerializer.new(current_user).as_json
      end

      private

      def auth_params
        params.permit(:email, :password, :password_confirmation, :first_name, :last_name, :phone, :referral_code_used)
      end

      def authenticate!
        header = request.headers["Authorization"]
        token = header&.split&.last if header&.start_with?("Bearer ")
        decoded = JsonWebToken.decode(token) if token
        @current_user = User.find_by(id: decoded[:user_id]) if decoded
        unless @current_user
          render(json: { error: "Unauthorized" }, status: :unauthorized)
          return false
        end
        true
      end

      def current_user
        @current_user
      end
    end
  end
end
