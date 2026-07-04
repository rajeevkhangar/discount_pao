# frozen_string_literal: true

class CommissionPolicy < ApplicationPolicy
  def index?
    RolePermissions.module_access?(user, :commissions)
  end

  def update?
    admin? && can?(:commissions, :update)
  end
end
