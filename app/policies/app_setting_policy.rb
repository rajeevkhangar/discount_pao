# frozen_string_literal: true

class AppSettingPolicy < ApplicationPolicy
  def index?
    admin? && can?(:app_settings, :read)
  end

  def update?
    admin? && can?(:app_settings, :update)
  end
end
