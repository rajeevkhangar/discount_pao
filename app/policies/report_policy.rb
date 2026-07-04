# frozen_string_literal: true

class ReportPolicy < ApplicationPolicy
  def index?
    RolePermissions.module_access?(user, :reports)
  end
end
