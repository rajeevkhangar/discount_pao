# frozen_string_literal: true

class SitemapController < ActionController::Base
  def index
    @stores = Store.active.ordered
    @categories = Category.active.ordered
    respond_to do |format|
      format.xml
    end
  end
end
