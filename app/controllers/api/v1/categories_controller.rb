# frozen_string_literal: true

module Api
  module V1
    class CategoriesController < ApplicationController
      def index
        categories = Category.active.ordered.includes(:stores)
        render json: categories, each_serializer: CategorySerializer
      end

      def show
        category = Category.friendly.find(params[:id])
        render json: category, serializer: CategorySerializer, include_stores: true
      end
    end
  end
end
