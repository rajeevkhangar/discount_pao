# frozen_string_literal: true

class ApplicationPolicy
  attr_reader :user, :record

  def initialize(user, record)
    @user = user
    @record = record
  end

  def index?
    false
  end

  def show?
    false
  end

  def create?
    false
  end

  def new?
    create?
  end

  def update?
    false
  end

  def edit?
    update?
  end

  def destroy?
    false
  end

  class Scope
    def initialize(user, scope)
      @user = user
      @scope = scope
    end

    def resolve
      raise NotImplementedError, "You must define #resolve in #{self.class}"
    end

    private

    attr_reader :user, :scope
  end

  private

  def admin?
    user&.admin?
  end

  def employee?
    user&.employee?
  end

  def vendor?
    user&.vendor?
  end

  def staff?
    user&.staff?
  end

  def can?(module_key, action)
    RolePermissions.can?(user, module_key, action)
  end

  def vendor_owns_store?(store)
    vendor? && store&.vendor_id == user.id
  end

  def vendor_owns_record_store?
    return false unless record.respond_to?(:store)

    vendor_owns_store?(record.store)
  end
end
