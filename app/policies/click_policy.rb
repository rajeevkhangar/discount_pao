# frozen_string_literal: true

class ClickPolicy < ApplicationPolicy
  def index?
    can?(:clicks, :read)
  end

  def show?
    return index? if admin? || employee?
    return vendor_owns_store?(record.store) if vendor?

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
