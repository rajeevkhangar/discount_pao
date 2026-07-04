# frozen_string_literal: true

module PunditHelper
  def pundit_policy_scope(scope)
    policy_scope(scope)
  end
end
