class UsersController < ApplicationController

  before_action :authenticate_user_by_id, only: [:show]
  before_action :authenticate_user, only: [:get_job_data]
  
  def index
    @users = User.all
    render json: @users
  end

  def show
    if @user.admin?
      @users = User.all
      job_applications = JobApplication.all
    render json: { users: @users, job_applications: job_applications }
    else
      @user 
      job_applications = @user.job_applications
    render json: { user: @user, job_applications: job_applications }
    end
    
  end
  def get_job_data
    if @user.admin?
      @users = User.all
      job_applications = JobApplication.all
    render json: { users: @users, job_applications: job_applications }
    else
      @user 
      job_applications = @user.job_applications
    render json: { user: @user, job_applications: job_applications }
    end
  end

  private
  
  def authenticate_user_by_id
    @user = User.find_by(id: params[:id])
    unless @user
      render json: { error: "User not found" }
      return
    end
  end

  def authenticate_user
    @user = User.find_by(email: params[:email].to_s, password:  params[:password].to_s )
    unless @user
      render json: { error: "User not found" }, status: :unauthorized 
      return
    end
  end

end
