# frozen_string_literal: true

module Api
  module V1
    class CashbackTransactionsController < ApplicationController
      include Authenticable

      def index
        transactions = current_user.cashback_transactions.recent.includes(:store)
        render json: transactions, each_serializer: CashbackTransactionSerializer
      end

      def show
        transaction = current_user.cashback_transactions.find(params[:id])
        render json: transaction, serializer: CashbackTransactionSerializer
      end
    end
  end
end
