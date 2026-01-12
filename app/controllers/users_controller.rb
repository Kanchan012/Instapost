# app/controllers/users_controller.rb
class UsersController < ApplicationController
  before_action :set_user, only: [:show, :edit, :update, :destroy]
  before_action :authenticate_user, only: [:edit, :update, :destroy]
  before_action :authorize_user, only: [:edit, :update, :destroy]

  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    if @user.save
      session[:user_id] = @user.id
      flash[:notice] = "Account created successfully!"
      redirect_to @user
    else
      flash.now[:alert] = "Error creating account."
      render :new
    end
  end

  def show
    @user = User.find(params[:id])
  end

  def edit
    # @user is already set by set_user & authorized by authorize_user
  end

  def update
    if @user.update(user_params)
      flash[:notice] = "Profile updated successfully!"
      redirect_to @user
    else
      flash.now[:alert] = "Error updating profile."
      render :edit
    end
  end

  def destroy
    @user.destroy
    reset_session if current_user == @user
    flash[:notice] = "Account deleted successfully."
    redirect_to root_path
  end

  private

  def set_user
    @user = User.find(params[:id])
  end

  def authorize_user
    unless current_user == @user
      flash[:alert] = "You are not authorized to perform this action."
      redirect_to root_path
    end
  end

  def user_params
    params.require(:user).permit(:email, :password, :password_confirmation, :photo)
  end
end
