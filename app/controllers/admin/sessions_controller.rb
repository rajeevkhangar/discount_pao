# frozen_string_literal: true

module Admin
  class SessionsController < ActionController::Base
    layout "admin_login"
    protect_from_forgery with: :exception

    def new
      user = User.find_by(id: session[:admin_user_id])
      redirect_to admin_root_path if user&.panel_access?
    end

    def create
      user = User.find_by(email: params[:email].to_s.downcase.strip)

      if user&.panel_access? && user.authenticate(params[:password])
        session[:admin_user_id] = user.id
        redirect_to admin_root_path, notice: "Welcome back, #{user.first_name}!"
      else
        flash.now[:alert] = "Invalid credentials or insufficient access."
        render :new, status: :unprocessable_entity
      end
    end

    def destroy
      session.delete(:admin_user_id)
      redirect_to admin_login_path, notice: "Logged out successfully."
    end
  end
end
