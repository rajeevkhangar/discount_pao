# frozen_string_literal: true

module Admin
  class ReportsController < BaseController
    skip_after_action :verify_policy_scoped, only: :index

    def index
      authorize :report, :index?

      @date_range = (30.days.ago.to_date..Date.current)
      scope_clicks = policy_scope(Click)
      scope_cashbacks = policy_scope(CashbackTransaction)

      @report = {
        total_clicks: scope_clicks.count,
        clicks_this_month: scope_clicks.where("clicked_at >= ?", Time.current.beginning_of_month).count,
        total_cashback_amount: scope_cashbacks.confirmed.sum(:cashback_amount).round(2),
        pending_cashback_amount: scope_cashbacks.pending.sum(:cashback_amount).round(2),
        total_users: User.customer.count,
        active_stores: policy_scope(Store).active.count,
        top_stores_by_clicks: scope_clicks.joins(:store).group("stores.name")
                                           .order(Arel.sql("COUNT(*) DESC")).limit(5).count,
        cashbacks_by_status: scope_cashbacks.group(:status).count
      }
    end
  end
end
