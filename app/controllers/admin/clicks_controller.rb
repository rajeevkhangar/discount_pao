# frozen_string_literal: true

module Admin
  class ClicksController < BaseController
    before_action :set_click, only: :show

    def index
      authorize Click
      @q = policy_scope(Click).ransack(params[:q])
      @clicks = @q.result.includes(:user, :store).order(clicked_at: :desc).page(params[:page]).per(20)
    end

    def show
      authorize @click
    end

    private

    def set_click
      @click = policy_scope(Click).find(params[:id])
    end
  end
end
