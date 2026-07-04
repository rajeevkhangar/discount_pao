# frozen_string_literal: true

module Admin
  class UsersController < BaseController
    before_action :set_user, only: %i[show edit update]

    def index
      authorize User
      @q = policy_scope(User).ransack(params[:q])
      @users = @q.result.order(created_at: :desc).page(params[:page]).per(20)
    end

    def show
      authorize @user
    end

    def edit
      authorize @user
    end

    def update
      authorize @user
      if @user.update(user_params)
        redirect_to admin_user_path(@user), notice: "User updated successfully."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    private

    def set_user
      @user = policy_scope(User).find(params[:id])
    end

    def user_params
      params.require(:user).permit(:first_name, :last_name, :phone, :status, :role)
    end
  end
end
