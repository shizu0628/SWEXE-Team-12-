class Admin::PhotoPostsController < ApplicationController
  before_action :require_admin

  def index
    @pending_posts = PhotoPost.where(status: "審査中").includes(:user, :spot).order(created_at: :desc)
    @reviewed_posts = PhotoPost.where.not(status: "審査中").includes(:user, :spot).order(updated_at: :desc).limit(10)
  end

  def approve
    photo_post = PhotoPost.find(params[:id])
    reward = photo_post.spot.reward_points

    ActiveRecord::Base.transaction do
      photo_post.update!(status: "承認")
      user = photo_post.user
      user.update!(current_points: user.current_points + reward)
      user.point_transactions.create!(
        amount: reward,
        transaction_type: "獲得"
      )
    end

    redirect_to admin_photo_posts_path, notice: "投稿を承認し、#{reward} pt を付与しました。"
  end

  def reject
    photo_post = PhotoPost.find(params[:id])
    photo_post.update!(status: "却下")
    redirect_to admin_photo_posts_path, notice: "投稿を却下しました。"
  end

  private

  def require_admin
    unless current_user&.role == "admin"
      redirect_to root_path, alert: "管理者権限が必要です。"
    end
  end
end