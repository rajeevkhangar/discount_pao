# frozen_string_literal: true

module Admin
  class DashboardController < BaseController
    def index
      authorize :dashboard, :index?

      scope_stores = policy_scope(Store)
      scope_clicks = policy_scope(Click)

      @stats = {
        users: current_admin.admin? || current_admin.employee? ? User.count : nil,
        stores: scope_stores.count,
        offers: policy_scope(Offer).count,
        categories: Category.count,
        pending_cashbacks: policy_scope(CashbackTransaction).pending.count,
        confirmed_cashbacks: policy_scope(CashbackTransaction).confirmed.count,
        pending_withdrawals: current_admin.vendor? ? nil : Withdrawal.pending.count,
        total_cashback_paid: WalletTransaction.credit.confirmed.sum(:amount).round(2),
        total_withdrawn: Withdrawal.completed.sum(:amount).round(2),
        clicks_today: scope_clicks.where("clicked_at >= ?", Time.current.beginning_of_day).count
      }
      @recent_users = User.order(created_at: :desc).limit(5) if can_access_module?(:users)
      @recent_users ||= []
      @pending_withdrawals = Withdrawal.pending.recent.limit(5) if can_access_module?(:withdrawals)
      @pending_withdrawals ||= []
      @pending_cashbacks = policy_scope(CashbackTransaction).pending.recent.includes(:user, :store).limit(5)
      @top_stores = scope_stores.active.order(cashback_rate: :desc).limit(5)
    end
  end
end
