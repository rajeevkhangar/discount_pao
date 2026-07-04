# frozen_string_literal: true

module Admin
  class SettingsController < BaseController
    skip_after_action :verify_policy_scoped, only: :index

    def index
      authorize AppSetting
      @settings = AppSetting.order(:key)
    end

    def update
      authorize AppSetting
      settings_params.each do |key, value|
        AppSetting.set(key, value)
      end
      redirect_to admin_settings_path, notice: "Settings updated successfully."
    end

    private

    def settings_params
      params.require(:settings).permit(
        :signup_bonus, :referral_commission_rate, :min_withdrawal_amount, :platform_name
      )
    end
  end
end
