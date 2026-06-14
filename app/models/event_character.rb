class EventCharacter < ApplicationRecord
  belongs_to :event
  belongs_to :character

  validates :character_id, uniqueness: { scope: :event_id }
end
