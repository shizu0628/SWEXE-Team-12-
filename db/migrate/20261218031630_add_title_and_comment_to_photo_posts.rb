class AddTitleAndCommentToPhotoPosts < ActiveRecord::Migration[8.1]
  def change
    add_column :photo_posts, :title, :string
    add_column :photo_posts, :comment, :text
  end
end
