# frozen_string_literal: true

module Api
  module V1
    class DashboardController < ApplicationController
      include Authenticable

      def show
        wallet = current_user.wallet
        pending_cashbacks = current_user.cashback_transactions.pending.recent.limit(5)
        confirmed_cashbacks = current_user.cashback_transactions.confirmed.recent.limit(5)
        recent_clicks = current_user.clicks.recent.includes(:store).limit(5)

        render json: {
          wallet: WalletSerializer.new(wallet).as_json,
          stats: {
            total_clicks: current_user.clicks.count,
            pending_cashbacks: current_user.cashback_transactions.pending.count,
            confirmed_cashbacks: current_user.cashback_transactions.confirmed.count,
            total_referrals: current_user.referrals.count,
            min_withdrawal: ReferralService::MIN_WITHDRAWAL_AMOUNT
          },
          pending_cashbacks: ActiveModelSerializers::SerializableResource.new(
            pending_cashbacks, each_serializer: CashbackTransactionSerializer
          ).as_json,
          recent_clicks: ActiveModelSerializers::SerializableResource.new(
            recent_clicks, each_serializer: ClickSerializer
          ).as_json,
          referral: ReferralService.stats_for(current_user)
        }
      end
    end
  end
end
