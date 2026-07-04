# frozen_string_literal: true

class OfferPolicy < ApplicationPolicy
  def index?
    can?(:offers, :read)
  end

  def show?
    index? && (admin? || employee? || vendor_owns_record_store?)
  end

  def create?
    can?(:offers, :create)
  end

  def update?
    return true if admin? && can?(:offers, :update)
    return false if employee?

    vendor? && vendor_owns_record_store? && can?(:offers, :update)
  end

  def destroy?
    return admin? && can?(:offers, :destroy) if admin?
    return vendor? && vendor_owns_record_store? && can?(:offers, :destroy) if vendor?

    false
  end

  class Scope < Scope
    def resolve
      if user.admin? || user.employee?
        scope.all
      elsif user.vendor?
        scope.joins(:store).where(stores: { vendor_id: user.id })
      else
        scope.none
      end
    end
  end
end
