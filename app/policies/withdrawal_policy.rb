# frozen_string_literal: true

class WithdrawalPolicy < ApplicationPolicy
  def index?
    can?(:withdrawals, :read)
  end

  def show?
    index?
  end

  def process_withdrawal?
    (admin? || employee?) && can?(:withdrawals, :process) && record.pending?
  end

  def reject?
    (admin? || employee?) && can?(:withdrawals, :reject) && record.pending?
  end

  class Scope < Scope
    def resolve
      scope.all
    end
  end
end
