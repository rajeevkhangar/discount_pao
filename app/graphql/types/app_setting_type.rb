# frozen_string_literal: true

module Types
  class AppSettingType < Types::BaseObject
    field :key, String, null: false
    field :value, String, null: true
    field :description, String, null: true
  end
end
