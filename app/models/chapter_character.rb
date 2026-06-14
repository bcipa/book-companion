class ChapterCharacter < ApplicationRecord
  belongs_to :chapter
  belongs_to :character

  has_many :notes, as: :notable, dependent: :destroy

  # What the character is doing in this chapter. String-backed so the DB stays
  # readable; prefixed because a value named "present" would otherwise clobber
  # Object#present? (use status_present?, status_died?, …).
  enum :status, {
    present: "present",
    mentioned: "mentioned",
    introduced: "introduced",
    died: "died",
    departed: "departed"
  }, prefix: true, default: "present"

  validates :character_id, uniqueness: { scope: :chapter_id, message: "is already in this chapter" }
end
