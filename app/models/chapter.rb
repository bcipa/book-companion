class Chapter < ApplicationRecord
  belongs_to :book

  has_many :chapter_characters, dependent: :destroy
  has_many :characters, through: :chapter_characters
  has_many :chapter_locations, dependent: :destroy
  has_many :locations, through: :chapter_locations
  has_many :events, as: :eventable, dependent: :destroy
  has_many :notes, as: :notable, dependent: :destroy

  # Titles are optional — some books have only numbered or unnamed chapters.

  # A non-blank label for page titles etc.
  def display_title
    title.presence || (number.present? ? "Chapter #{number}" : "Untitled chapter")
  end

  # Characters from this book that aren't in this chapter yet.
  def available_characters
    book.characters.where.not(id: character_ids).order(:name)
  end

  # Book locations not yet linked to this chapter.
  def available_locations
    book.locations.where.not(id: location_ids).order(:name)
  end
end
