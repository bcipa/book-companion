class ChapterLocation < ApplicationRecord
  belongs_to :chapter
  belongs_to :location

  validates :location_id, uniqueness: { scope: :chapter_id, message: "is already in this chapter" }
end
