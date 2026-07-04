# frozen_string_literal: true

class UserPolicy < ApplicationPolicy
  def index?
    can?(:users, :read)
  end

  def show?
    index?
  end

  def update?
    admin? && can?(:users, :update)
  end

  def edit?
    update?
  end

  class Scope < Scope
    def resolve
      scope.all
    end
  end
end
