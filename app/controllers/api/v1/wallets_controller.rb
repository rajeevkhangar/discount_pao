# frozen_string_literal: true

module Api
  module V1
    class WalletsController < ApplicationController
      include Authenticable

      def show
        render json: current_user.wallet, serializer: WalletSerializer
      end

      def transactions
        transactions = current_user.wallet_transactions.recent.page(params[:page]).per(20)
        render json: {
          transactions: ActiveModelSerializers::SerializableResource.new(
            transactions, each_serializer: WalletTransactionSerializer
          ).as_json,
          meta: pagination_meta(transactions)
        }
      end

      private

      def pagination_meta(collection)
        {
          current_page: collection.current_page,
          total_pages: collection.total_pages,
          total_count: collection.total_count
        }
      end
    end
  end
end
