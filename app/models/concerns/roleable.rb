# frozen_string_literal: true

module Roleable
  extend ActiveSupport::Concern

  included do
    enum :role, { customer: 0, employee: 1, vendor: 2, admin: 3 }

    scope :staff, -> { where(role: %i[admin employee vendor]) }
    scope :panel_users, -> { where(role: %i[admin employee vendor]) }
  end

  def customer?
    role == "customer"
  end

  def employee?
    role == "employee"
  end

  def vendor?
    role == "vendor"
  end

  def admin?
    role == "admin"
  end

  def staff?
    admin? || employee? || vendor?
  end

  def panel_access?
    staff?
  end

  # Legacy alias
  def user?
    customer?
  end
end
