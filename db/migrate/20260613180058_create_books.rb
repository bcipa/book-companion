class CreateBooks < ActiveRecord::Migration[8.1]
  def change
    create_table :books do |t|
      t.string :title
      t.string :author
      t.integer :year
      t.string :genres
      t.string :themes
      t.text :notes

      t.timestamps
    end
  end
end
