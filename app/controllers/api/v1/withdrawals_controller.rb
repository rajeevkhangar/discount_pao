# frozen_string_literal: true

module Api
  module V1
    class WithdrawalsController < ApplicationController
      include Authenticable

      def index
        withdrawals = current_user.withdrawals.recent
        render json: withdrawals, each_serializer: WithdrawalSerializer
      end

      def create
        withdrawal = current_user.withdrawals.new(withdrawal_params)

        if withdrawal.save
          render json: withdrawal, serializer: WithdrawalSerializer, status: :created
        else
          render json: { errors: withdrawal.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def show
        withdrawal = current_user.withdrawals.find(params[:id])
        render json: withdrawal, serializer: WithdrawalSerializer
      end

      private

      def withdrawal_params
        params.require(:withdrawal).permit(:amount, :payment_method, payment_details: {})
      end
    end
  end
end
