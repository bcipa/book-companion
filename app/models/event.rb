class Event < ApplicationRecord
  belongs_to :eventable, polymorphic: true
  belongs_to :location, optional: true

  has_many :event_characters, dependent: :destroy
  has_many :characters, through: :event_characters
  has_many :notes, as: :notable, dependent: :destroy

  validates :title, presence: true

  scope :ordered, -> { order(:position, :id) }

  before_create :assign_default_position

  # The book this event ultimately belongs to (events hang off a book, chapter,
  # or character), used to scope the location picker.
  def book
    eventable.is_a?(Book) ? eventable : eventable.book
  end

  # Swap position with the adjacent event in the same timeline.
  def move(direction)
    siblings = eventable.events.ordered.to_a
    index = siblings.index { |e| e.id == id }
    return if index.nil?

    target = direction.to_s == "up" ? (index.zero? ? nil : siblings[index - 1]) : siblings[index + 1]
    return if target.nil?

    Event.transaction do
      a, b = position, target.position
      update_column(:position, b)
      target.update_column(:position, a)
    end
  end

  private

  def assign_default_position
    self.position ||= (eventable.events.maximum(:position) || 0) + 1
  end
end
