# frozen_string_literal: true

module Api
  module V1
    class StoresController < ApplicationController
      def index
        stores = Store.active.ordered.includes(:category, :offers)
        stores = stores.where(category_id: params[:category_id]) if params[:category_id].present?
        stores = stores.featured if params[:featured] == "true"
        render json: stores, each_serializer: StoreSerializer
      end

      def show
        store = Store.friendly.find(params[:id])
        render json: store, serializer: StoreSerializer, include_offers: true
      end
    end
  end
end
