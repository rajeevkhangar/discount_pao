# frozen_string_literal: true

class SupportTicketPolicy < ApplicationPolicy
  def index?
    admin? || employee?
  end

  def show?
    index?
  end

  def create?
    admin? && can?(:support_tickets, :create)
  end

  def update?
    (admin? || employee?) && can?(:support_tickets, :update)
  end

  def destroy?
    admin? && can?(:support_tickets, :destroy)
  end

  class Scope < Scope
    def resolve
      scope.all
    end
  end
end
