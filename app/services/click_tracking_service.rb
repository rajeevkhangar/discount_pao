# frozen_string_literal: true

class ClickTrackingService
  def self.track!(user:, store:, offer: nil, request: nil)
    affiliate_url = store.generate_affiliate_url(user_id: user.id)

    click = Click.create!(
      user: user,
      store: store,
      offer: offer,
      ip_address: request&.remote_ip,
      user_agent: request&.user_agent,
      affiliate_url: affiliate_url,
      clicked_at: Time.current
    )

    click.update!(affiliate_url: store.generate_affiliate_url(user_id: user.id, click_id: click.id))
    click
  end
end
