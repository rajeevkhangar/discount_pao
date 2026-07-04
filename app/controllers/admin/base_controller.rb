# frozen_string_literal: true

module Admin
  class BaseController < ActionController::Base
    include Pundit::Authorization

    layout "admin"
    protect_from_forgery with: :exception

    before_action :authenticate_panel_user!
    after_action :verify_authorized, except: :index, unless: :skip_pundit_verify?
    after_action :verify_policy_scoped, only: :index, unless: :skip_pundit_verify?

    rescue_from Pundit::NotAuthorizedError, with: :user_not_authorized

    helper_method :current_admin, :can_access_module?

    private

    def current_admin
      @current_admin ||= User.find_by(id: session[:admin_user_id]) if session[:admin_user_id]
    end

    def pundit_user
      current_admin
    end

    def authenticate_panel_user!
      return if current_admin&.panel_access?

      redirect_to admin_login_path, alert: "Please login to access the admin panel."
    end

    def user_not_authorized
      redirect_to admin_root_path, alert: "You are not authorized to perform this action."
    end

    def can_access_module?(module_key)
      RolePermissions.module_access?(current_admin, module_key)
    end

    def skip_pundit_verify?
      false
    end
  end
end
