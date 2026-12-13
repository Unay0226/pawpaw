class CreateShops < ActiveRecord::Migration[8.1]
  def change
    create_table :shops do |t|
      t.text :body

      t.timestamps
    end
  end
end
