class AddCategoryToTweets < ActiveRecord::Migration[8.1]
  def change
    add_column :tweets, :category, :string, default: "cafe", null: false
  end
end
