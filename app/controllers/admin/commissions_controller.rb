# frozen_string_literal: true

module Admin
  class CommissionsController < BaseController
    skip_after_action :verify_policy_scoped, only: :index

    def index
      authorize :commission, :index?

      @commission_settings = {
        referral_commission_rate: AppSetting.get("referral_commission_rate", 10),
        signup_bonus: AppSetting.get("signup_bonus", 30),
        default_cashback_rate: AppSetting.get("default_cashback_rate", 5)
      }
      @store_commissions = policy_scope(Store).active.order(cashback_rate: :desc).limit(20)
    end

    def update
      authorize :commission, :update?
      AppSetting.set("referral_commission_rate", params[:referral_commission_rate], value_type: "float")
      AppSetting.set("signup_bonus", params[:signup_bonus], value_type: "integer")
      AppSetting.set("default_cashback_rate", params[:default_cashback_rate], value_type: "float")
      redirect_to admin_commissions_path, notice: "Commission settings updated."
    end
  end
end
