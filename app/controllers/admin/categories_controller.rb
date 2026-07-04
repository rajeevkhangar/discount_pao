# frozen_string_literal: true

module Admin
  class CategoriesController < BaseController
    before_action :set_category, only: %i[show edit update destroy]

    def index
      authorize Category
      @q = policy_scope(Category).ransack(params[:q])
      @categories = @q.result.ordered.page(params[:page]).per(20)
    end

    def show
      authorize @category
    end

    def new
      @category = Category.new
      authorize @category
    end

    def create
      @category = Category.new(category_params)
      authorize @category
      if @category.save
        redirect_to admin_categories_path, notice: "Category created successfully."
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
      authorize @category
    end

    def update
      authorize @category
      if @category.update(category_params)
        redirect_to admin_categories_path, notice: "Category updated successfully."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      authorize @category
      @category.destroy
      redirect_to admin_categories_path, notice: "Category deleted."
    end

    private

    def set_category
      @category = policy_scope(Category).friendly.find(params[:id])
    end

    def category_params
      params.require(:category).permit(:name, :slug, :description, :icon_url, :position, :active)
    end
  end
end
