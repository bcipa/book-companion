class Note < ApplicationRecord
  belongs_to :notable, polymorphic: true

  validates :body, presence: true

  # Only these models can carry notes. Used to safely resolve a notable from
  # request params in NotesController.
  NOTABLE_TYPES = %w[Chapter Character ChapterCharacter Event Location].freeze
end
