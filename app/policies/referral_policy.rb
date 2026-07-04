# frozen_string_literal: true

class ReferralPolicy < ApplicationPolicy
  def index?
    RolePermissions.module_access?(user, :referrals)
  end

  def show?
    index?
  end
end
