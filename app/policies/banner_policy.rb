# frozen_string_literal: true

class BannerPolicy < ApplicationPolicy
  def index?
    admin? || employee?
  end

  def show?
    index?
  end

  def create?
    admin? && can?(:banners, :create)
  end

  def update?
    admin? && can?(:banners, :update)
  end

  def destroy?
    admin? && can?(:banners, :destroy)
  end

  class Scope < Scope
    def resolve
      scope.all
    end
  end
end
