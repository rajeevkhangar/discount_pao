# frozen_string_literal: true

module Types
  class CategoryType < Types::BaseObject
    field :id, ID, null: false
    field :name, String, null: false
    field :slug, String, null: false
    field :description, String, null: true
    field :icon_url, String, null: true
    field :active, Boolean, null: false
    field :stores, [Types::StoreType], null: false

    def stores
      object.stores.active.ordered
    end
  end
end
