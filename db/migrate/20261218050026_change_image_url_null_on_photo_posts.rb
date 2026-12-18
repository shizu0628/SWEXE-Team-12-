class ChangeImageUrlNullOnPhotoPosts < ActiveRecord::Migration[8.0]
  def change
    change_column_null :photo_posts, :image_url, true
  end
end