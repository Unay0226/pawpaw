class AddCatImagesToCafes < ActiveRecord::Migration[8.1]
  def change
    add_column :cafes, :cat_images, :text
  end
end
