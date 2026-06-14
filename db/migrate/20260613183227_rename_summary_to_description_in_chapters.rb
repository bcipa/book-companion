class RenameSummaryToDescriptionInChapters < ActiveRecord::Migration[8.1]
  def change
    rename_column :chapters, :summary, :description
  end
end
