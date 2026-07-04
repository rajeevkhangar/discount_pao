# frozen_string_literal: true

module Admin
  class SupportTicketsController < BaseController
    before_action :set_ticket, only: %i[show edit update destroy]

    def index
      authorize SupportTicket
      @q = policy_scope(SupportTicket).ransack(params[:q])
      @tickets = @q.result.includes(:user, :assignee).recent.page(params[:page]).per(20)
    end

    def show
      authorize @ticket
    end

    def new
      @ticket = SupportTicket.new
      authorize @ticket
      @users = User.customer.order(:email)
      @assignees = User.where(role: %i[admin employee])
    end

    def create
      @ticket = SupportTicket.new(ticket_params)
      authorize @ticket
      @users = User.customer.order(:email)
      @assignees = User.where(role: %i[admin employee])

      if @ticket.save
        redirect_to admin_support_tickets_path, notice: "Support ticket created."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
      authorize @ticket
      @assignees = User.where(role: %i[admin employee])
    end

    def update
      authorize @ticket
      @assignees = User.where(role: %i[admin employee])

      if @ticket.update(ticket_params)
        @ticket.update!(resolved_at: Time.current) if @ticket.resolved? && @ticket.resolved_at.nil?
        redirect_to admin_support_ticket_path(@ticket), notice: "Ticket updated."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      authorize @ticket
      @ticket.destroy
      redirect_to admin_support_tickets_path, notice: "Ticket deleted."
    end

    private

    def set_ticket
      @ticket = policy_scope(SupportTicket).find(params[:id])
    end

    def ticket_params
      params.require(:support_ticket).permit(
        :user_id, :assigned_to_id, :subject, :description, :status, :priority, :admin_notes
      )
    end
  end
end
