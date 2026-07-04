# frozen_string_literal: true

module Api
  module V1
    class BannersController < ApplicationController
      def index
        banners = Banner.active.ordered
        render json: banners, each_serializer: BannerSerializer
      end
    end
  end
end
