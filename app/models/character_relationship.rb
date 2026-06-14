class CharacterRelationship < ApplicationRecord
  belongs_to :character
  belongs_to :related_character, class_name: "Character"

  KINDS = %w[
    family parent child sibling spouse romantic
    friend enemy ally rival mentor coworker other
  ].freeze

  # How a relationship reads from the other character's side. Symmetric kinds
  # (friend, rival, …) map to themselves via the default.
  INVERSE_KINDS = {
    "parent" => "child",
    "child" => "parent",
    "mentor" => "mentee"
  }.freeze

  validates :kind, presence: true, inclusion: { in: KINDS }
  validate :not_self

  # Label to show on the related character's page (the reverse direction).
  def inverse_kind_label
    INVERSE_KINDS.fetch(kind, kind)
  end

  private

  def not_self
    errors.add(:related_character, "can't be the same character") if related_character_id == character_id
  end
end
