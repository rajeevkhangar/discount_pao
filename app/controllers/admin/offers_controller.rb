# frozen_string_literal: true

module Admin
  class OffersController < BaseController
    before_action :set_offer, only: %i[show edit update destroy]
    before_action :load_stores, only: %i[new create edit update]

    def index
      authorize Offer
      @q = policy_scope(Offer).ransack(params[:q])
      @offers = @q.result.includes(:store).order(created_at: :desc).page(params[:page]).per(20)
    end

    def show
      authorize @offer
    end

    def new
      @offer = Offer.new
      authorize @offer
    end

    def create
      @offer = Offer.new(offer_params)
      authorize @offer
      if @offer.save
        redirect_to admin_offers_path, notice: "Offer created successfully."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
      authorize @offer
    end

    def update
      authorize @offer
      if @offer.update(offer_params)
        redirect_to admin_offers_path, notice: "Offer updated successfully."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      authorize @offer
      @offer.destroy
      redirect_to admin_offers_path, notice: "Offer deleted."
    end

    private

    def set_offer
      @offer = policy_scope(Offer).find(params[:id])
    end

    def load_stores
      @stores = policy_scope(Store).active.ordered
    end

    def offer_params
      params.require(:offer).permit(
        :store_id, :title, :description, :cashback_percentage, :coupon_code,
        :offer_type, :start_date, :end_date, :active, :featured
      )
    end
  end
end
