# frozen_string_literal: true

class OutController < ActionController::Base
  def show
    destination = Affiliate::RedirectService.redirect!(tracking_code: params[:tracking_code])
    redirect_to destination, allow_other_host: true
  rescue ActiveRecord::RecordNotFound
    redirect_to root_path, alert: "This shopping link has expired or is invalid."
  end

  private

  def root_path
    "/"
  end
end
