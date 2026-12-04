module Admin
  class PhotoPostsController < ApplicationController
    before_action :require_admin

    def index
      @pending_posts = PhotoPost.includes(:user, :spot).where(status: "審査中").order(created_at: :asc)
      @reviewed_posts = PhotoPost.includes(:user, :spot).where.not(status: "審査中").order(updated_at: :desc).limit(20)
    end

    def approve
      photo_post = PhotoPost.find(params[:id])

      unless photo_post.status == "審査中"
        return redirect_to admin_photo_posts_path, alert: "この投稿はすでに審査完了しています。"
      end

      ActiveRecord::Base.transaction do
        photo_post.lock!
        raise ActiveRecord::Rollback unless photo_post.status == "審査中"

        user = photo_post.user
        spot = photo_post.spot
        user.lock!

        photo_post.update!(status: "承認済み")
        user.update!(current_points: user.current_points.to_i + spot.points)
        user.point_transactions.create!(
          transaction_type: "獲得",
          amount: spot.points,
          photo_post: photo_post
        )
      end

      redirect_to admin_photo_posts_path, notice: "#{photo_post.user.name}さんの投稿を承認し、#{photo_post.spot.points}ポイントを付与しました。"
    rescue ActiveRecord::RecordInvalid => e
      redirect_to admin_photo_posts_path, alert: "承認処理に失敗しました: #{e.record.errors.full_messages.join(', ')}"
    end

    def reject
      photo_post = PhotoPost.find(params[:id])

      unless photo_post.status == "審査中"
        return redirect_to admin_photo_posts_path, alert: "この投稿はすでに審査完了しています。"
      end

      photo_post.update!(status: "却下")
      redirect_to admin_photo_posts_path, notice: "#{photo_post.user.name}さんの投稿を却下しました。"
    end

    private

    def require_admin
      unless current_user&.role == "admin"
        redirect_to root_path, alert: "管理者権限が必要です。"
      end
    end
  end
end