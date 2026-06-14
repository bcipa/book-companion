class CreateChapterCharacters < ActiveRecord::Migration[8.1]
  def change
    create_table :chapter_characters do |t|
      t.references :chapter, null: false, foreign_key: true
      t.references :character, null: false, foreign_key: true
      t.text :summary

      t.timestamps
    end

    add_index :chapter_characters, %i[chapter_id character_id], unique: true
  end
end
