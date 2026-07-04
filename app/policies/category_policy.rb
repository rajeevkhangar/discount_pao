# frozen_string_literal: true

class CategoryPolicy < ApplicationPolicy
  def index?
    can?(:categories, :read) || admin? || employee?
  end

  def show?
    index?
  end

  def create?
    admin? && can?(:categories, :create)
  end

  def update?
    admin? && can?(:categories, :update)
  end

  def destroy?
    admin? && can?(:categories, :destroy)
  end

  class Scope < Scope
    def resolve
      scope.all
    end
  end
end
