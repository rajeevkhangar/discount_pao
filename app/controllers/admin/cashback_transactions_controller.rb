# frozen_string_literal: true

module Admin
  class CashbackTransactionsController < BaseController
    before_action :set_transaction, only: %i[show confirm reject]

    def index
      authorize CashbackTransaction
      @q = policy_scope(CashbackTransaction).ransack(params[:q])
      @transactions = @q.result.includes(:user, :store).recent.page(params[:page]).per(20)
    end

    def show
      authorize @transaction
    end

    def confirm
      authorize @transaction, :confirm?
      if @transaction.confirm!
        ReferralService.confirm_signup_bonus!(@transaction.user)
        ReferralService.credit_referral_commission!(@transaction)
        redirect_to admin_cashback_transactions_path, notice: "Cashback ##{@transaction.id} confirmed."
      else
        redirect_to admin_cashback_transaction_path(@transaction), alert: "Cannot confirm this transaction."
      end
    end

    def reject
      authorize @transaction, :reject?
      @transaction.update!(status: :rejected)
      redirect_to admin_cashback_transactions_path, notice: "Cashback ##{@transaction.id} rejected."
    end

    private

    def set_transaction
      @transaction = policy_scope(CashbackTransaction).find(params[:id])
    end
  end
end
