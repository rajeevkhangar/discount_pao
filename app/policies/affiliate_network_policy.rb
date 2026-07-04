# frozen_string_literal: true

class AffiliateNetworkPolicy < ApplicationPolicy
  def index?
    admin? || employee?
  end

  def show?
    index?
  end

  def create?
    admin?
  end

  def update?
    admin?
  end

  def destroy?
    admin?
  end

  class Scope < Scope
    def resolve
      scope.all
    end
  end
end
