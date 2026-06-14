class CreateCharacters < ActiveRecord::Migration[8.1]
  def change
    create_table :characters do |t|
      t.references :book, null: false, foreign_key: true
      t.string :name
      t.string :role
      t.text :description

      t.timestamps
    end
  end
end
