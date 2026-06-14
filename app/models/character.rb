class Character < ApplicationRecord
  belongs_to :book

  has_many :chapter_characters, dependent: :destroy
  has_many :chapters, through: :chapter_characters
  # Events the character is tagged in (events themselves live on chapters).
  has_many :event_characters, dependent: :destroy
  has_many :events, through: :event_characters
  has_many :notes, as: :notable, dependent: :destroy

  # Relationships this character initiates, plus the reverse side so deleting a
  # character cleans up rows that point back at them.
  has_many :character_relationships, dependent: :destroy
  has_many :related_characters, through: :character_relationships
  has_many :inverse_relationships, class_name: "CharacterRelationship",
           foreign_key: :related_character_id, dependent: :destroy

  validates :name, presence: true

  # Other characters in the same book (candidates for a relationship).
  def other_characters
    book.characters.where.not(id: id).order(:name)
  end

  # Relationships shown on this character's page — both the ones this character
  # initiated and the reverse side of ones pointing at them — so a link added on
  # either character appears on both. Each entry: { rel:, other:, label:,
  # incoming: }. Deduped by (other character, label) preferring the owned side.
  def relationship_links
    outgoing = character_relationships.includes(:related_character).map do |rel|
      { rel: rel, other: rel.related_character, label: rel.kind, incoming: false }
    end
    incoming = inverse_relationships.includes(:character).map do |rel|
      { rel: rel, other: rel.character, label: rel.inverse_kind_label, incoming: true }
    end
    (outgoing + incoming).uniq { |link| [ link[:other].id, link[:label].downcase ] }
  end
end
