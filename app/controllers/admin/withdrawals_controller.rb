# frozen_string_literal: true

module Admin
  class WithdrawalsController < BaseController
    before_action :set_withdrawal, only: %i[show process_withdrawal reject]

    def index
      authorize Withdrawal
      @q = policy_scope(Withdrawal).ransack(params[:q])
      @withdrawals = @q.result.includes(:user).recent.page(params[:page]).per(20)
    end

    def show
      authorize @withdrawal
    end

    def process_withdrawal
      authorize @withdrawal, :process_withdrawal?
      if @withdrawal.process!
        redirect_to admin_withdrawals_path, notice: "Withdrawal ##{@withdrawal.id} processed successfully."
      else
        redirect_to admin_withdrawal_path(@withdrawal), alert: "Failed to process withdrawal."
      end
    end

    def reject
      authorize @withdrawal, :reject?
      @withdrawal.update!(status: :cancelled)
      redirect_to admin_withdrawals_path, notice: "Withdrawal ##{@withdrawal.id} rejected."
    end

    private

    def set_withdrawal
      @withdrawal = policy_scope(Withdrawal).find(params[:id])
    end
  end
end
