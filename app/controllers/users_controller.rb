class UsersController < ApplicationController
  skip_before_action :require_login, only: [:new, :create]

  def new
    @user = User.new
  end
  # ...以下そのまま

  def create
    @user = User.new(user_params)
    @user.role = "tourist"
    @user.current_points = 0

    if @user.save
      session[:user_id] = @user.id
      redirect_to root_path, notice: "新規登録が完了しました！ようこそ、#{@user.name} さん"
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def user_params
    params.require(:user).permit(:name, :email, :password, :password_confirmation)
  end
end