class CreatePerfumes < ActiveRecord::Migration[8.1]
  def change
    create_table :perfumes do |t|
      t.references :user, null: false, foreign_key: true
      t.string :answer1
      t.string :answer2
      t.string :answer3
      t.string :result_type

      t.timestamps
    end
  end
end
