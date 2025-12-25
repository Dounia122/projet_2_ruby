class CreatePosts < ActiveRecord::Migration[8.1]
  def change
    create_table :posts do |t|
      t.string :title, null: false
      t.text :body
      t.integer :status, default: 0, null: false
      t.integer :views_count, default: 0
      t.references :user, null: false, foreign_key: true
      t.timestamps
    end
  end
end
