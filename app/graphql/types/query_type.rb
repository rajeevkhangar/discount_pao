# frozen_string_literal: true

module Types
  class QueryType < Types::BaseObject
    field :categories, [Types::CategoryType], null: false
    field :category, Types::CategoryType, null: true do
      argument :slug, String, required: true
    end
    field :stores, [Types::StoreType], null: false do
      argument :featured, Boolean, required: false
      argument :category_id, ID, required: false
    end
    field :store, Types::StoreType, null: true do
      argument :slug, String, required: true
    end
    field :products, [Types::ProductType], null: false do
      argument :featured, Boolean, required: false
      argument :category_id, ID, required: false
    end
    field :product, Types::ProductType, null: true do
      argument :slug, String, required: true
    end
    field :banners, [Types::BannerType], null: false
    field :deals, Types::DealsType, null: false
    field :search, [Types::StoreType], null: false do
      argument :query, String, required: true
    end
    field :search_results, Types::SearchResultsType, null: false do
      argument :query, String, required: true
    end
    field :me, Types::UserType, null: true
    field :wallet, Types::WalletType, null: true
    field :cashback_transactions, [Types::CashbackTransactionType], null: false
    field :withdrawals, [Types::WithdrawalType], null: false
    field :referral_stats, Types::ReferralStatsType, null: true
    field :my_referrals, [Types::ReferralEntryType], null: false
    field :my_support_tickets, [Types::SupportTicketType], null: false
    field :admin_stats, Types::AdminStatsType, null: true
    field :admin_cashbacks, [Types::CashbackTransactionType], null: false do
      argument :status, String, required: false
    end
    field :admin_withdrawals, [Types::WithdrawalType], null: false do
      argument :status, String, required: false
    end
    field :admin_stores, [Types::StoreType], null: false
    field :admin_offers, [Types::OfferType], null: false
    field :admin_banners, [Types::BannerType], null: false
    field :admin_categories, [Types::CategoryType], null: false
    field :admin_clicks, [Types::AdminClickType], null: false
    field :admin_users, [Types::AdminUserType], null: false
    field :admin_referrals, [Types::AdminUserType], null: false
    field :admin_support_tickets, [Types::SupportTicketType], null: false
    field :admin_affiliate_networks, [Types::AffiliateNetworkType], null: false
    field :admin_affiliate_conversions, [Types::AffiliateConversionType], null: false
    field :admin_reports, Types::ReportStatsType, null: true
    field :admin_settings, [Types::AppSettingType], null: false

    def categories
      Category.active.ordered
    end

    def category(slug:)
      Category.friendly.find(slug)
    end

    def stores(featured: nil, category_id: nil)
      scope = Store.active.ordered.includes(:category)
      scope = scope.featured if featured
      scope = scope.where(category_id: category_id) if category_id
      scope
    end

    def store(slug:)
      Store.friendly.find(slug)
    end

    def products(featured: nil, category_id: nil)
      scope = Product.active.ordered.includes(:category, product_offers: :store)
      scope = scope.featured if featured
      scope = scope.where(category_id: category_id) if category_id
      scope
    end

    def product(slug:)
      Product.friendly.find(slug)
    end

    def banners
      Banner.active.ordered
    end

    def deals
      {
        top_coupons: Offer.active.where.not(coupon_code: [nil, ""]).includes(:store).limit(12),
        featured_deals: Offer.active.featured.includes(:store).limit(12),
        top_cashback_stores: Store.active.order(cashback_rate: :desc).limit(12),
        featured_products: Product.active.featured.includes(:category, product_offers: :store).ordered.limit(12)
      }
    end

    def search(query:)
      Store.active.ransack(name_or_description_cont: query).result.limit(20)
    end

    def search_results(query:)
      {
        stores: Store.active.ransack(name_or_description_cont: query).result.limit(20),
        products: Product.active.ransack(name_or_brand_or_description_cont: query).result.limit(20),
        offers: Offer.active.current.ransack(title_or_description_cont: query).result.includes(:store).limit(20)
      }
    end

    def me
      context[:current_user]
    end

    def wallet
      user = context[:current_user]
      return nil unless user

      user.wallet
    end

    def cashback_transactions
      user = context[:current_user]
      raise GraphQL::ExecutionError, "Authentication required" unless user

      user.cashback_transactions.recent.includes(:store).limit(50)
    end

    def withdrawals
      user = context[:current_user]
      raise GraphQL::ExecutionError, "Authentication required" unless user

      user.withdrawals.recent.limit(50)
    end

    def referral_stats
      user = context[:current_user]
      raise GraphQL::ExecutionError, "Authentication required" unless user

      ReferralService.stats_for(user)
    end

    def my_referrals
      user = context[:current_user]
      raise GraphQL::ExecutionError, "Authentication required" unless user

      user.referrals.order(created_at: :desc).limit(50)
    end

    def my_support_tickets
      user = context[:current_user]
      raise GraphQL::ExecutionError, "Authentication required" unless user

      user.support_tickets.recent.limit(50)
    end

    def admin_stats
      user = require_staff!
      scope_stores = staff_store_scope(user)
      {
        users_count: user.admin? || user.employee? ? User.count : nil,
        stores_count: scope_stores.count,
        pending_cashbacks: staff_cashback_scope(user).pending.count,
        pending_withdrawals: user.vendor? ? nil : Withdrawal.pending.count,
        clicks_today: staff_click_scope(user).where("clicked_at >= ?", Time.current.beginning_of_day).count
      }
    end

    def admin_cashbacks(status: nil)
      user = require_staff!
      scope = staff_cashback_scope(user).includes(:user, :store).recent.limit(50)
      scope = scope.where(status: status) if status.present?
      scope
    end

    def admin_withdrawals(status: nil)
      user = require_staff!
      raise GraphQL::ExecutionError, "Not authorized" if user.vendor?

      scope = Withdrawal.recent.includes(:user).limit(50)
      scope = scope.where(status: status) if status.present?
      scope
    end

    def admin_stores
      user = require_staff!
      staff_store_scope(user).includes(:category).ordered.limit(100)
    end

    def admin_offers
      user = require_staff!
      scope = if user.admin? || user.employee?
                Offer.all
              else
                Offer.joins(:store).where(stores: { vendor_id: user.id })
              end
      scope.includes(:store).order(created_at: :desc).limit(100)
    end

    def admin_banners
      require_staff!
      raise GraphQL::ExecutionError, "Not authorized" unless context[:current_user].admin? || context[:current_user].employee?

      Banner.ordered.limit(50)
    end

    def admin_categories
      require_staff!
      raise GraphQL::ExecutionError, "Not authorized" unless context[:current_user].admin? || context[:current_user].employee?

      Category.ordered
    end

    def admin_clicks
      user = require_staff!
      staff_click_scope(user).includes(:user, :store).recent.limit(50)
    end

    def admin_users
      user = require_staff!
      raise GraphQL::ExecutionError, "Not authorized" unless user.admin? || user.employee?

      User.order(created_at: :desc).limit(100)
    end

    def admin_referrals
      user = require_staff!
      raise GraphQL::ExecutionError, "Not authorized" unless user.admin? || user.employee?

      User.where.not(referred_by_id: nil).order(created_at: :desc).limit(100)
    end

    def admin_support_tickets
      user = require_staff!
      raise GraphQL::ExecutionError, "Not authorized" if user.vendor?

      SupportTicket.recent.includes(:user).limit(50)
    end

    def admin_affiliate_networks
      user = require_staff!
      raise GraphQL::ExecutionError, "Not authorized" unless user.admin? || user.employee?

      AffiliateNetwork.ordered
    end

    def admin_affiliate_conversions
      user = require_staff!
      raise GraphQL::ExecutionError, "Not authorized" unless user.admin? || user.employee?

      AffiliateConversion.recent.includes(:user, :store, :affiliate_network).limit(50)
    end

    def admin_reports
      user = require_staff!
      raise GraphQL::ExecutionError, "Not authorized" if user.vendor?

      scope_clicks = staff_click_scope(user)
      scope_cashbacks = staff_cashback_scope(user)

      {
        total_clicks: scope_clicks.count,
        clicks_this_month: scope_clicks.where("clicked_at >= ?", Time.current.beginning_of_month).count,
        total_cashback_amount: scope_cashbacks.confirmed.sum(:cashback_amount).round(2),
        pending_cashback_amount: scope_cashbacks.pending.sum(:cashback_amount).round(2),
        total_users: User.customer.count,
        active_stores: staff_store_scope(user).active.count,
        cashbacks_by_status: scope_cashbacks.group(:status).count,
        top_stores_by_clicks: scope_clicks.joins(:store).group("stores.name")
                                          .order(Arel.sql("COUNT(*) DESC")).limit(5).count
      }
    end

    def admin_settings
      user = require_staff!
      raise GraphQL::ExecutionError, "Not authorized" unless user.admin?

      AppSetting.order(:key)
    end

    private

    def require_staff!
      user = context[:current_user]
      raise GraphQL::ExecutionError, "Authentication required" unless user
      raise GraphQL::ExecutionError, "Staff access required" unless user.panel_access?

      user
    end

    def staff_store_scope(user)
      if user.admin? || user.employee?
        Store.all
      else
        Store.where(vendor_id: user.id)
      end
    end

    def staff_cashback_scope(user)
      if user.admin? || user.employee?
        CashbackTransaction.all
      else
        CashbackTransaction.joins(:store).where(stores: { vendor_id: user.id })
      end
    end

    def staff_click_scope(user)
      if user.admin? || user.employee?
        Click.all
      else
        Click.joins(:store).where(stores: { vendor_id: user.id })
      end
    end
  end
end
