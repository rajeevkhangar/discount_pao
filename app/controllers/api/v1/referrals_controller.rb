# frozen_string_literal: true

module Api
  module V1
    class ReferralsController < ApplicationController
      include Authenticable

      def show
        referrals = current_user.referrals.order(created_at: :desc)
        render json: {
          stats: ReferralService.stats_for(current_user),
          referrals: referrals.map do |r|
            {
              id: r.id,
              name: r.full_name,
              email: r.email,
              joined_at: r.created_at,
              total_earned: r.cashback_transactions.confirmed.sum(:cashback_amount)
            }
          end
        }
      end
    end
  end
end
