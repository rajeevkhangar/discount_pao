# frozen_string_literal: true

class AffiliateConversionPolicy < ApplicationPolicy
  def index?
    admin? || employee?
  end

  def show?
    index?
  end

  def confirm?
    (admin? || employee?) && record.pending?
  end

  def reject?
    (admin? || employee?) && record.pending?
  end

  class Scope < Scope
    def resolve
      scope.all
    end
  end
end
