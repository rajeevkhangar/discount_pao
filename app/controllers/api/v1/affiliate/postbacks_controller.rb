# frozen_string_literal: true

module Api
  module V1
    module Affiliate
      class PostbacksController < ApplicationController
        def create
          network = AffiliateNetwork.friendly.find(params[:network_slug])
          conversion = ::Affiliate::PostbackProcessor.process!(
            network: network,
            params: postback_params,
            raw_body: request.raw_post
          )

          render json: {
            status: "ok",
            conversion_id: conversion.id,
            cashback_transaction_id: conversion.cashback_transaction_id
          }, status: :ok
        rescue ::Affiliate::PostbackProcessor::PostbackError => e
          render json: { error: e.message }, status: :unprocessable_entity
        rescue ActiveRecord::RecordNotFound => e
          render json: { error: e.message }, status: :not_found
        end

        private

        def postback_params
          params.permit!
        end
      end
    end
  end
end
