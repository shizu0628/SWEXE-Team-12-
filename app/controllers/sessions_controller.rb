class SessionsController < ApplicationController
  skip_before_action :require_login, only: [:new, :create, :guest_login]

  def new
  end
  # ...以下そのまま
  def create
    # 既存の簡易選択ログイン（emailなしでuser_idが送られた場合）にも互換対応
    if params[:user_id].present?
      user = User.find(params[:user_id])
      session[:user_id] = user.id
      redirect_to root_path, notice: "#{user.name} としてログインしました"
      return
    end

    user = User.find_by(email: params[:email])
    if user&.authenticate(params[:password])
      session[:user_id] = user.id
      redirect_to root_path, notice: "#{user.name} としてログインしました"
    else
      flash.now[:alert] = "メールアドレスまたはパスワードが正しくありません"
      render :new, status: :unprocessable_entity
    end
  end

  # サイトを見るだけの簡単ゲストログイン
  def guest_login
    guest = User.find_or_create_by!(email: "guest@spotlink.example.com") do |u|
      u.name = "ゲスト観光客"
      u.role = "tourist"
      u.current_points = 0
      u.password = SecureRandom.hex(10)
    end
    session[:user_id] = guest.id
    redirect_to spots_path, notice: "ゲスト（閲覧・お試し）としてログインしました"
  end

  def destroy
    session[:user_id] = nil
    redirect_to login_path, notice: "ログアウトしました"
  end
end