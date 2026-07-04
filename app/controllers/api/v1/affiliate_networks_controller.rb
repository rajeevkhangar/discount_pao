# frozen_string_literal: true

module Api
  module V1
    class AffiliateNetworksController < ApplicationController
      def index
        networks = AffiliateNetwork.active.ordered
        render json: networks, each_serializer: AffiliateNetworkSerializer
      end
    end
  end
end
