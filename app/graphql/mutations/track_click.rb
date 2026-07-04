# frozen_string_literal: true

module Mutations
  class TrackClick < BaseMutation
    description "Track affiliate click and get redirect URL"

    argument :store_id, ID, required: true
    argument :offer_id, ID, required: false

    field :click, Types::ClickType, null: false

    def resolve(store_id:, offer_id: nil)
      user = require_user!
      store = Store.find(store_id)
      offer = offer_id ? Offer.find(offer_id) : nil
      request = context[:request]

      click = ClickTrackingService.track!(user: user, store: store, offer: offer, request: request)
      { click: click }
    end
  end
end
