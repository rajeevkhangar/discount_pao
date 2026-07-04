# frozen_string_literal: true

module RolePermissions
  MODULES = {
    dashboard: %i[admin employee vendor],
    reports: %i[admin employee],
    stores: { admin: %i[create read update destroy], employee: %i[read], vendor: %i[create read update] },
    categories: { admin: %i[create read update destroy], employee: %i[read] },
    offers: { admin: %i[create read update destroy], employee: %i[read], vendor: %i[create read update destroy] },
    banners: { admin: %i[create read update destroy], employee: %i[read] },
    users: { admin: %i[read update], employee: %i[read] },
    cashback_transactions: { admin: %i[read update confirm reject], employee: %i[read update confirm reject] },
    withdrawals: { admin: %i[read update process reject], employee: %i[read update process reject] },
    clicks: { admin: %i[read], employee: %i[read], vendor: %i[read] },
    referrals: { admin: %i[read], employee: %i[read] },
    support_tickets: { admin: %i[create read update destroy], employee: %i[read update] },
    app_settings: { admin: %i[read update] },
    commissions: { admin: %i[read update], employee: %i[read] },
    affiliate_networks: { admin: %i[create read update destroy], employee: %i[read] },
    affiliate_conversions: { admin: %i[read update confirm reject], employee: %i[read update confirm reject] }
  }.freeze

  def self.can?(user, module_key, action)
    return false unless user&.panel_access?

    role = user.role.to_sym
    config = MODULES[module_key.to_sym]
    return false unless config

    if config.is_a?(Array)
      config.include?(role)
    else
      config[role]&.include?(action.to_sym)
    end
  end

  def self.module_access?(user, module_key)
    return false unless user&.panel_access?

    role = user.role.to_sym
    config = MODULES[module_key.to_sym]
    return false unless config

    config.is_a?(Array) ? config.include?(role) : config.key?(role)
  end
end
