# frozen_string_literal: true

class CashbackTransactionPolicy < ApplicationPolicy
  def index?
    can?(:cashback_transactions, :read)
  end

  def show?
    return index? if admin? || employee?
    return vendor_owns_store?(record.store) if vendor?

    false
  end

  def confirm?
    (admin? || employee?) && can?(:cashback_transactions, :confirm) && record.pending?
  end

  def reject?
    (admin? || employee?) && can?(:cashback_transactions, :reject) && record.pending?
  end

  def update?
    (admin? || employee?) && can?(:cashback_transactions, :update)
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
