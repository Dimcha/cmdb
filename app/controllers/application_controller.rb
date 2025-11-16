class ApplicationController < ActionController::Base
  before_action :authenticate_user!
  before_action :authorize_user

  private

  def authorize_user
    return if devise_controller?
    return if request.get?
    return if current_user&.admin?

    redirect_to root_path, alert: "Not allowed"
  end
end
