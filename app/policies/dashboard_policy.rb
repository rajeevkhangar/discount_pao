# frozen_string_literal: true

class DashboardPolicy < ApplicationPolicy
  def index?
    RolePermissions.module_access?(user, :dashboard)
  end
end
