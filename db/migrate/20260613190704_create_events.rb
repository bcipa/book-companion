class CreateEvents < ActiveRecord::Migration[8.1]
  def change
    create_table :events do |t|
      t.references :eventable, polymorphic: true, null: false
      t.string :title, null: false
      t.text :description
      t.integer :position
      t.references :location, null: true, foreign_key: true

      t.timestamps
    end
  end
end
