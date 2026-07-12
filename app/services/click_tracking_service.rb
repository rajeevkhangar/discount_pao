# frozen_string_literal: true

class ClickTrackingService
  def self.track!(user:, store:, offer: nil, product: nil, request: nil, destination_path: nil)
    network = store.resolved_affiliate_network
    tracking_code = nil

    click = Click.new(
      user: user,
      store: store,
      offer: offer,
      product: product,
      affiliate_network: network,
      ip_address: request&.remote_ip,
      user_agent: request&.user_agent,
      clicked_at: Time.current,
      status: :created,
      affiliate_url: store.website_url.to_s
    )
    click.save!

    destination_url = if network
                        network.build_destination_url(
                          store: store,
                          tracking_code: click.tracking_code,
                          user_id: user.id,
                          destination_path: destination_path
                        )
                      else
                        store.generate_affiliate_url(user_id: user.id, tracking_code: click.tracking_code)
                      end

    click.update!(affiliate_url: destination_url, destination_url: destination_url)
    click
  end
end
