# frozen_string_literal: true

module Admin
  class AffiliateNetworksController < BaseController
    before_action :set_network, only: %i[show edit update destroy]

    def index
      authorize AffiliateNetwork
      @networks = policy_scope(AffiliateNetwork).ordered.page(params[:page]).per(20)
    end

    def show
      authorize @network
    end

    def new
      @network = AffiliateNetwork.new
      authorize @network
    end

    def create
      @network = AffiliateNetwork.new(network_params)
      authorize @network
      if @network.save
        redirect_to admin_affiliate_networks_path, notice: "Affiliate network created."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
      authorize @network
    end

    def update
      authorize @network
      if @network.update(network_params)
        redirect_to admin_affiliate_networks_path, notice: "Affiliate network updated."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      authorize @network
      @network.destroy
      redirect_to admin_affiliate_networks_path, notice: "Affiliate network deleted."
    end

    private

    def set_network
      @network = policy_scope(AffiliateNetwork).friendly.find(params[:id])
    end

    def network_params
      params.require(:affiliate_network).permit(
        :name, :slug, :network_type, :affiliate_id, :tracking_param,
        :url_template, :postback_secret, :active, :description
      )
    end
  end
end
