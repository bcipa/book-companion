class CreateCharacterRelationships < ActiveRecord::Migration[8.1]
  def change
    create_table :character_relationships do |t|
      t.references :character, null: false, foreign_key: true
      t.references :related_character, null: false, foreign_key: { to_table: :characters }
      t.string :kind, null: false
      t.text :description

      t.timestamps
    end

    add_index :character_relationships, %i[character_id related_character_id kind], unique: true,
              name: "index_character_relationships_uniqueness"
  end
end
