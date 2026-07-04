# frozen_string_literal: true

class StorePolicy < ApplicationPolicy
  def index?
    can?(:stores, :read)
  end

  def show?
    can?(:stores, :read) && (admin? || employee? || vendor_owns_store?(record))
  end

  def create?
    can?(:stores, :create)
  end

  def update?
    return true if admin?
    return can?(:stores, :update) if employee?

    vendor? && vendor_owns_store?(record)
  end

  def destroy?
    admin? && can?(:stores, :destroy)
  end

  class Scope < Scope
    def resolve
      if user.admin? || user.employee?
        scope.all
      elsif user.vendor?
        scope.where(vendor_id: user.id)
      else
        scope.none
      end
    end
  end
end
