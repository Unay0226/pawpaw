class CreateAnimals < ActiveRecord::Migration[8.1]
  def change
    create_table :animals do |t|
      t.references :cafe, null: false, foreign_key: true
      t.string :name
      t.string :species
      t.string :age
      t.text :personality

      t.timestamps
    end
  end
end
