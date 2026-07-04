# frozen_string_literal: true

module Affiliate
  class UrlBuilder
    def self.build(network:, store:, tracking_code:, user_id: nil, destination_path: nil)
      new(network: network, store: store, tracking_code: tracking_code, user_id: user_id,
          destination_path: destination_path).build
    end

    def initialize(network:, store:, tracking_code:, user_id: nil, destination_path: nil)
      @network = network
      @store = store
      @tracking_code = tracking_code
      @user_id = user_id
      @destination_path = destination_path
    end

    def build
      case @network.network_type.to_sym
      when :flipkart then build_flipkart_url
      when :amazon then build_amazon_url
      when :myntra then build_myntra_url
      when :ajio then build_ajio_url
      else build_generic_url
      end
    end

    private

    def build_flipkart_url
      base = @destination_path.presence || @store.website_url.presence || "https://www.flipkart.com"
      uri = URI.parse(base)
      params = URI.decode_www_form(uri.query || "")
      params << ["affid", @network.affiliate_id] if @network.affiliate_id.present?
      params << [@network.tracking_param.presence || "affExtParam1", @tracking_code]
      uri.query = URI.encode_www_form(params)
      uri.to_s
    rescue URI::InvalidURIError
      build_generic_url
    end

    def build_amazon_url
      base = @destination_path.presence || @store.website_url.presence || "https://www.amazon.in"
      uri = URI.parse(base)
      params = URI.decode_www_form(uri.query || "")
      params << ["tag", @network.affiliate_id] if @network.affiliate_id.present?
      params << ["ascsubtag", @tracking_code]
      uri.query = URI.encode_www_form(params)
      uri.to_s
    rescue URI::InvalidURIError
      build_generic_url
    end

    def build_myntra_url
      base = @destination_path.presence || @store.website_url.presence || "https://www.myntra.com"
      append_query(base, utm_source: "discountpao", utm_medium: "affiliate",
                   utm_campaign: @network.affiliate_id, sub_id: @tracking_code)
    end

    def build_ajio_url
      base = @destination_path.presence || @store.website_url.presence || "https://www.ajio.com"
      append_query(base, utm_source: "discountpao", affiliate_id: @network.affiliate_id, sub_id: @tracking_code)
    end

    def build_generic_url
      template = @network.url_template.presence || @store.affiliate_url_template.presence || @store.website_url
      return @store.website_url if template.blank?

      apply_placeholders(template)
    end

    def apply_placeholders(template)
      template
        .gsub("{tracking_code}", @tracking_code)
        .gsub("{click_id}", @tracking_code)
        .gsub("{user_id}", @user_id.to_s)
        .gsub("{affiliate_id}", @network.affiliate_id.to_s)
        .gsub("{store_slug}", @store.slug)
        .gsub("{destination_url}", CGI.escape(@store.website_url.to_s))
    end

    def append_query(base, extra_params)
      uri = URI.parse(base)
      params = URI.decode_www_form(uri.query || "")
      extra_params.each { |k, v| params << [k.to_s, v.to_s] if v.present? }
      uri.query = URI.encode_www_form(params)
      uri.to_s
    rescue URI::InvalidURIError
      build_generic_url
    end
  end
end
