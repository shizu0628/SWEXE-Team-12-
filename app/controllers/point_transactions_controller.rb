class PointTransactionsController < ApplicationController
  def index
    # 自分のポイント獲得・利用履歴（新しい順）
    @point_transactions = current_user.point_transactions.order(created_at: :desc)
    # 自分の写真投稿と審査ステータス一覧（新しい順）
    @photo_posts = current_user.photo_posts.includes(:spot).order(created_at: :desc)
  end

  def new
    @point_transaction = PointTransaction.new
  end

  def create
    use_points = params.dig(:point_transaction, :amount).to_i

    if use_points <= 0
      @point_transaction = PointTransaction.new
      flash.now[:alert] = "利用ポイントは1以上の整数を入力してください"
      render :new, status: :unprocessable_entity
      return
    end

    if use_points > current_user.current_points
      @point_transaction = PointTransaction.new
      flash.now[:alert] = "保有ポイント（#{current_user.current_points} pt）を超えています"
      render :new, status: :unprocessable_entity
      return
    end

    # ポイント残高の減算と履歴作成をトランザクションで安全に実行
    ActiveRecord::Base.transaction do
      current_user.update!(current_points: current_user.current_points - use_points)
      current_user.point_transactions.create!(
        amount: -use_points,
        transaction_type: "利用"
      )
    end

    redirect_to point_transactions_path, notice: "#{use_points} pt を利用しました！（QR決済完了）"
  rescue ActiveRecord::RecordInvalid => e
    @point_transaction = PointTransaction.new
    flash.now[:alert] = "ポイント利用に失敗しました: #{e.message}"
    render :new, status: :unprocessable_entity
  end
end