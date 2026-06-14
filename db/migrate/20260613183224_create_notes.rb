class CreateNotes < ActiveRecord::Migration[8.1]
  def change
    create_table :notes do |t|
      t.text :body
      t.references :notable, polymorphic: true, null: false

      t.timestamps
    end
  end
end
