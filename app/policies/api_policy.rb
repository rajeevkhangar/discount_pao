# frozen_string_literal: true

class ApiPolicy < ApplicationPolicy
  def customer_access?
    user&.customer? || user&.staff?
  end

  def staff_only?
    user&.staff?
  end

  def admin_only?
    user&.admin?
  end
end
