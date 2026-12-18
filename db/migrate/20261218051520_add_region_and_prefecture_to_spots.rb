class AddRegionAndPrefectureToSpots < ActiveRecord::Migration[8.1]
  def change
    add_column :spots, :region, :string
    add_column :spots, :prefecture, :string
  end
end
