class SpotsController < ApplicationController
  def index
    @selected_region = params[:region]
    @selected_prefecture = params[:prefecture]

    @spots = Spot.all
    @spots = @spots.where(region: @selected_region) if @selected_region.present?
    @spots = @spots.where(prefecture: @selected_prefecture) if @selected_prefecture.present?
  end

  def new
    @spot = Spot.new(
      region: params[:region],
      prefecture: params[:prefecture],
      reward_points: 100
    )
  end

  def create
    @spot = Spot.new(spot_params)
    if @spot.save
      redirect_to spots_path(region: @spot.region, prefecture: @spot.prefecture),
                  notice: "「#{@spot.name}」を登録しました！"
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def spot_params
    params.require(:spot).permit(:name, :description, :region, :prefecture, :reward_points)
  end
end