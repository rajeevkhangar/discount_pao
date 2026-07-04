# frozen_string_literal: true

module Admin
  class AffiliateConversionsController < BaseController
    before_action :set_conversion, only: %i[show confirm reject]

    def index
      authorize AffiliateConversion
      @q = policy_scope(AffiliateConversion).ransack(params[:q])
      @conversions = @q.result.includes(:user, :store, :affiliate_network, :click).recent.page(params[:page]).per(20)
    end

    def show
      authorize @conversion
    end

    def confirm
      authorize @conversion, :confirm?
      tx = @conversion.cashback_transaction
      if tx&.confirm!
        ReferralService.confirm_signup_bonus!(tx.user)
        ReferralService.credit_referral_commission!(tx)
        @conversion.update!(status: :matched, processed_at: Time.current)
        redirect_to admin_affiliate_conversions_path, notice: "Conversion confirmed and cashback credited."
      else
        redirect_to admin_affiliate_conversion_path(@conversion), alert: "Cannot confirm this conversion."
      end
    end

    def reject
      authorize @conversion, :reject?
      @conversion.cashback_transaction&.update!(status: :rejected)
      @conversion.update!(status: :rejected, processed_at: Time.current)
      redirect_to admin_affiliate_conversions_path, notice: "Conversion rejected."
    end

    private

    def set_conversion
      @conversion = policy_scope(AffiliateConversion).find(params[:id])
    end
  end
end
