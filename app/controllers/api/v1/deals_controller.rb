# frozen_string_literal: true

module Api
  module V1
    class DealsController < ApplicationController
      def index
        coupons = Offer.active.current.where.not(coupon_code: [nil, ""]).includes(:store).limit(24)
        featured = Offer.active.current.featured.includes(:store).limit(12)
        top_cashback = Store.active.ordered.order(cashback_rate: :desc).limit(12)
        featured_products = Product.active.featured.includes(:category, product_offers: :store).ordered.limit(12)

        render json: {
          top_coupons: ActiveModelSerializers::SerializableResource.new(coupons, each_serializer: OfferSerializer).as_json,
          featured_deals: ActiveModelSerializers::SerializableResource.new(featured, each_serializer: OfferSerializer).as_json,
          top_cashback_stores: ActiveModelSerializers::SerializableResource.new(top_cashback, each_serializer: StoreSerializer).as_json,
          featured_products: ActiveModelSerializers::SerializableResource.new(featured_products, each_serializer: ProductSerializer).as_json
        }
      end
    end
  end
end
