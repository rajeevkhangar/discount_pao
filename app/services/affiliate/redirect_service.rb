# frozen_string_literal: true

module Affiliate
  class RedirectService
    def self.redirect!(tracking_code:)
      new(tracking_code: tracking_code).redirect!
    end

    def initialize(tracking_code:)
      @tracking_code = tracking_code.to_s.upcase.strip
    end

    def redirect!
      click = Click.find_by!(tracking_code: @tracking_code)
      raise ActiveRecord::RecordNotFound, "Click expired" if click.expired?

      destination = click.destination_url.presence || click.affiliate_url
      click.mark_redirected!
      destination
    end
  end
end
