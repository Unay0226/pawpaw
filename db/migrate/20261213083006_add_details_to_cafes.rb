class AddDetailsToCafes < ActiveRecord::Migration[8.1]
  def change
    add_column :cafes, :fee, :string
    add_column :cafes, :access, :text
    add_column :cafes, :activity, :text
  end
end
