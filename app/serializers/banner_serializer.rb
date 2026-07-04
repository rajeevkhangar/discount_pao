# frozen_string_literal: true

class BannerSerializer < ActiveModel::Serializer
  attributes :id, :title, :description, :image_url, :link_url, :badge_text, :position
end
