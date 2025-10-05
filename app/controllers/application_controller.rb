class ApplicationController < ActionController::Base
  require "pagy/extras/overflow"
  include Pagy::Backend
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  def authenticate_admin!
    unless current_user&.admin?
      redirect_to root_path, alert: "Access denied"
    end
  end
end
