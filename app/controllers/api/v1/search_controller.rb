# frozen_string_literal: true

module Api
  module V1
    class SearchController < ApplicationController
      def index
        query = params[:q].to_s.strip
        stores = Store.active.ordered.ransack(name_or_description_cont: query).result.limit(20)
        offers = Offer.active.current.includes(:store).ransack(title_or_description_cont: query).result.limit(20)
        products = Product.active.ordered.ransack(name_or_brand_or_description_cont: query).result.limit(20)

        render json: {
          stores: ActiveModelSerializers::SerializableResource.new(stores, each_serializer: StoreSerializer).as_json,
          offers: ActiveModelSerializers::SerializableResource.new(offers, each_serializer: OfferSerializer).as_json,
          products: ActiveModelSerializers::SerializableResource.new(products, each_serializer: ProductSerializer).as_json,
          query: query
        }
      end
    end
  end
end
