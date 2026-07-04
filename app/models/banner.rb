# frozen_string_literal: true

class Banner < ApplicationRecord
  validates :title, presence: true

  scope :active, -> { where(active: true) }
  scope :ordered, -> { order(position: :asc) }
end
