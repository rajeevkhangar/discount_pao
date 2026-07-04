# frozen_string_literal: true

module Admin
  class ReferralsController < BaseController
    skip_after_action :verify_policy_scoped, only: :index

    def index
      authorize :referral, :index?

      @q = User.where.not(referred_by_id: nil).ransack(params[:q])
      @referrals = @q.result.includes(:referrer).order(created_at: :desc).page(params[:page]).per(20)
      @top_referrers = User.joins(:referrals)
                           .select("users.*, COUNT(referrals_users.id) AS referrals_count")
                           .group("users.id")
                           .order("referrals_count DESC")
                           .limit(10)
    end

    def show
      authorize :referral, :show?
      @user = User.find(params[:id])
      @referrals = @user.referrals.order(created_at: :desc)
    end
  end
end
