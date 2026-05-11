class CreatePosts < ActiveRecord::Migration[7.0]
  def change
    create_table :posts do |t|
      t.string :title, null: false
      t.text :content, null: false
      t.string :author
      t.string :category
      t.integer :user_id

      t.timestamps
    end

    add_index :posts, :user_id
    add_index :posts, :created_at
  end
end
