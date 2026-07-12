# frozen_string_literal: true

module Api
  module V1
    class ProductsController < ApplicationController
      def index
        products = Product.active.ordered.includes(:category, product_offers: :store)
        products = products.where(category_id: params[:category_id]) if params[:category_id].present?
        products = products.where(brand: params[:brand]) if params[:brand].present?
        products = products.featured if params[:featured] == "true"
        render json: products, each_serializer: ProductSerializer
      end

      def show
        product = Product.friendly.find(params[:id])
        similar = Product.active
                         .where(category_id: product.category_id)
                         .where.not(id: product.id)
                         .ordered
                         .limit(10)
        brand_products = Product.active
                                .where(brand: product.brand)
                                .where.not(id: product.id)
                                .ordered
                                .limit(10)

        render json: {
          product: ActiveModelSerializers::SerializableResource.new(
            product,
            serializer: ProductSerializer,
            include_offers: true,
            include_variants: true
          ).as_json,
          similar_products: ActiveModelSerializers::SerializableResource.new(
            similar, each_serializer: ProductSerializer
          ).as_json,
          brand_products: ActiveModelSerializers::SerializableResource.new(
            brand_products, each_serializer: ProductSerializer
          ).as_json
        }
      end
    end
  end
end
