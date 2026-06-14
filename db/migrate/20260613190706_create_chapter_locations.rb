class CreateChapterLocations < ActiveRecord::Migration[8.1]
  def change
    create_table :chapter_locations do |t|
      t.references :chapter, null: false, foreign_key: true
      t.references :location, null: false, foreign_key: true

      t.timestamps
    end

    add_index :chapter_locations, %i[chapter_id location_id], unique: true
  end
end
