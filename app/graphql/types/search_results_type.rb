# frozen_string_literal: true

module Types
  class SearchResultsType < Types::BaseObject
    field :stores, [Types::StoreType], null: false
    field :products, [Types::ProductType], null: false
    field :offers, [Types::OfferType], null: false
  end
end
