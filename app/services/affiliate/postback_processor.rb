# frozen_string_literal: true

module Affiliate
  class PostbackProcessor
    class PostbackError < StandardError; end

    def self.process!(network:, params:, raw_body: nil)
      new(network: network, params: params, raw_body: raw_body).process!
    end

    def initialize(network:, params:, raw_body: nil)
      @network = network
      @params = params.to_h.with_indifferent_access
      @raw_body = raw_body
    end

    def process!
      verify_secret! if @network.postback_secret.present?

      tracking_code = extract_tracking_code
      raise PostbackError, "Missing tracking code" if tracking_code.blank?

      click = Click.find_by!(tracking_code: tracking_code)
      external_order_id = extract_order_id
      order_amount = extract_order_amount
      commission_amount = extract_commission_amount(order_amount, click)

      conversion = AffiliateConversion.find_or_initialize_by(
        affiliate_network: @network,
        external_order_id: external_order_id.presence || "auto-#{click.id}-#{Time.current.to_i}"
      )

      if conversion.persisted? && conversion.matched?
        conversion.update!(status: :duplicate)
        return conversion
      end

      conversion.assign_attributes(
        click: click,
        user: click.user,
        store: click.store,
        order_amount: order_amount,
        commission_amount: commission_amount,
        status: :pending,
        raw_payload: @params.merge(raw_body: @raw_body).compact,
        processed_at: Time.current
      )
      conversion.save!

      cashback = create_pending_cashback!(click, conversion, order_amount, commission_amount)
      conversion.update!(cashback_transaction: cashback)
      click.mark_converted!

      conversion
    end

    private

    def verify_secret!
      provided = @params[:secret].presence || @params[:token].presence
      raise PostbackError, "Invalid postback secret" unless ActiveSupport::SecurityUtils.secure_compare(
        provided.to_s, @network.postback_secret.to_s
      )
    end

    def extract_tracking_code
      param = @network.tracking_param.presence || "sub_id"
      @params[param] || @params[:tracking_code] || @params[:affExtParam1] || @params[:ascsubtag] || @params[:sub_id]
    end

    def extract_order_id
      @params[:order_id] || @params[:external_order_id] || @params[:transaction_id]
    end

    def extract_order_amount
      (@params[:order_amount] || @params[:sale_amount] || @params[:amount] || 0).to_f
    end

    def extract_commission_amount(order_amount, click)
      explicit = @params[:commission_amount] || @params[:commission]
      return explicit.to_f if explicit.present?

      rate = click.offer&.cashback_percentage || click.store.cashback_rate
      (order_amount * rate / 100.0).round(2)
    end

    def create_pending_cashback!(click, conversion, order_amount, commission_amount)
      CashbackTransaction.create!(
        user: click.user,
        store: click.store,
        click: click,
        order_amount: order_amount,
        cashback_amount: commission_amount,
        status: :pending,
        purchase_date: Time.current,
        external_order_id: conversion.external_order_id
      )
    end
  end
end
