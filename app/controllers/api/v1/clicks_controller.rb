# frozen_string_literal: true

module Api
  module V1
    class ClicksController < ApplicationController
      include Authenticable

      def create
        store = Store.find(params[:store_id])
        offer = Offer.find(params[:offer_id]) if params[:offer_id].present?
        product = Product.find(params[:product_id]) if params[:product_id].present?

        click = ClickTrackingService.track!(
          user: current_user,
          store: store,
          offer: offer,
          product: product,
          request: request,
          destination_path: params[:destination_path]
        )

        render json: click, serializer: ClickSerializer, status: :created
      end

      def index
        clicks = current_user.clicks.recent.includes(:store, :offer)
        render json: clicks, each_serializer: ClickSerializer
      end

      def simulate_purchase
        click = current_user.clicks.find(params[:id])
        order_amount = params[:order_amount].presence&.to_f || 4999.0

        transaction = CashbackSimulationService.simulate_purchase!(click: click, order_amount: order_amount)
        CashbackSimulationService.confirm_purchase!(transaction)

        render json: {
          message: "Demo purchase tracked! Cashback credited to your wallet.",
          cashback_transaction: CashbackTransactionSerializer.new(transaction.reload).as_json
        }
      end
    end
  end
end
