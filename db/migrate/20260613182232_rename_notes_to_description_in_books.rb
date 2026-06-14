class RenameNotesToDescriptionInBooks < ActiveRecord::Migration[8.1]
  def change
    rename_column :books, :notes, :description
  end
end
