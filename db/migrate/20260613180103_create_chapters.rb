class CreateChapters < ActiveRecord::Migration[8.1]
  def change
    create_table :chapters do |t|
      t.references :book, null: false, foreign_key: true
      t.integer :number
      t.string :title
      t.text :summary

      t.timestamps
    end
  end
end
