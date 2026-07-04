# frozen_string_literal: true

module Api
  module V1
    class OffersController < ApplicationController
      def index
        offers = Offer.active.current.includes(:store)
        offers = offers.where(store_id: params[:store_id]) if params[:store_id].present?
        offers = offers.featured if params[:featured] == "true"
        render json: offers, each_serializer: OfferSerializer
      end

      def show
        offer = Offer.find(params[:id])
        render json: offer, serializer: OfferSerializer
      end
    end
  end
end
