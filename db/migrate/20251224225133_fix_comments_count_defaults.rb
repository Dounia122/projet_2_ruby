class FixCommentsCountDefaults < ActiveRecord::Migration[8.1]
  def up
    execute "UPDATE posts SET comments_count = 0 WHERE comments_count IS NULL"
    change_column_default :posts, :comments_count, 0
    change_column_null :posts, :comments_count, false, 0
  end

  def down
    change_column_null :posts, :comments_count, true
    change_column_default :posts, :comments_count, nil
  end
end