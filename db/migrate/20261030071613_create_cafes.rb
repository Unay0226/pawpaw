class CreateCafes < ActiveRecord::Migration[8.1]
  def change
    create_table :cafes do |t|
      t.string :name
      t.string :address
      t.string :opening_hours
      t.text :description

      t.timestamps
    end
  end
end
