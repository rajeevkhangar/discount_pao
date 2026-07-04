# frozen_string_literal: true

module Admin
  class StoresController < BaseController
    before_action :set_store, only: %i[show edit update destroy]

    def index
      authorize Store
      @q = policy_scope(Store).ransack(params[:q])
      @stores = @q.result.includes(:category, :vendor).ordered.page(params[:page]).per(20)
    end

    def show
      authorize @store
    end

    def new
      @store = Store.new
      authorize @store
      @categories = Category.ordered
      @affiliate_networks = AffiliateNetwork.active.ordered
      @vendors = User.where(role: :vendor) if current_admin.admin?
    end

    def create
      @store = Store.new(store_params)
      @store.vendor = current_admin if current_admin.vendor?
      authorize @store
      @categories = Category.ordered
      @affiliate_networks = AffiliateNetwork.active.ordered
      @vendors = User.where(role: :vendor) if current_admin.admin?

      if @store.save
        redirect_to admin_stores_path, notice: "Store created successfully."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
      authorize @store
      @categories = Category.ordered
      @affiliate_networks = AffiliateNetwork.active.ordered
      @vendors = User.where(role: :vendor) if current_admin.admin?
    end

    def update
      authorize @store
      @categories = Category.ordered
      @affiliate_networks = AffiliateNetwork.active.ordered
      @vendors = User.where(role: :vendor) if current_admin.admin?

      if @store.update(store_params)
        redirect_to admin_stores_path, notice: "Store updated successfully."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      authorize @store
      @store.destroy
      redirect_to admin_stores_path, notice: "Store deleted."
    end

    private

    def set_store
      @store = policy_scope(Store).friendly.find(params[:id])
    end

    def store_params
      permitted = %i[category_id name slug description logo_url website_url affiliate_url_template
                     cashback_rate active featured position affiliate_network_id]
      permitted << :vendor_id if current_admin.admin?
      params.require(:store).permit(permitted)
    end
  end
end
