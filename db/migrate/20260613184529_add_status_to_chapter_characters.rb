class AddStatusToChapterCharacters < ActiveRecord::Migration[8.1]
  def change
    add_column :chapter_characters, :status, :string, null: false, default: "present"
  end
end
