class UsersController < ApplicationController
  before_action :set_user, only: [ :show ]
  before_action :authenticate_admin!, only: [ :index ]
  def index
    @users = User.order(:username)
  end
  def show
    # @posts = @user.posts.order(created_at: :desc).page(params[:page]).per(5)
  end

  private

  def set_user
    @user = User.friendly.find(params[:id])

  rescue ActiveRecord::RecordNotFound
    redirect_to root_path, alert: "User not found"
  end
end
