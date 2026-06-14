class CreateEventCharacters < ActiveRecord::Migration[8.1]
  def change
    create_table :event_characters do |t|
      t.references :event, null: false, foreign_key: true
      t.references :character, null: false, foreign_key: true

      t.timestamps
    end

    add_index :event_characters, %i[event_id character_id], unique: true
  end
end
