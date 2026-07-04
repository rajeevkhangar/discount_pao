# frozen_string_literal: true

class SupportTicket < ApplicationRecord
  enum :status, { open: 0, in_progress: 1, resolved: 2, closed: 3 }
  enum :priority, { low: 0, medium: 1, high: 2, urgent: 3 }

  belongs_to :user
  belongs_to :assignee, class_name: "User", foreign_key: :assigned_to_id, optional: true

  validates :subject, :description, presence: true

  scope :recent, -> { order(created_at: :desc) }

  def self.ransackable_attributes(_auth_object = nil)
    %w[subject status priority created_at]
  end

  def self.ransackable_associations(_auth_object = nil)
    %w[user assignee]
  end
end
