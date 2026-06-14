class Book < ApplicationRecord
  has_many :chapters, -> { order(:number) }, dependent: :destroy
  has_many :characters, -> { order(:name) }, dependent: :destroy
  has_many :locations, -> { order(:name) }, dependent: :destroy
  has_many :events, as: :eventable, dependent: :destroy

  has_one_attached :cover

  # Reading status. Prefixed methods (status_reading?, status_read?, …) avoid any
  # clash with IO-ish names like `read`.
  enum :status, {
    reading: "reading",
    read: "read",
    unread: "unread"
  }, prefix: true, default: "unread"

  # Order the "My Library" sections are shown in.
  STATUS_ORDER = %w[reading read unread].freeze

  validates :title, presence: true

  # genres and themes are stored as simple comma-separated strings so you can
  # jot things down as you read without any extra setup.
  def genre_list
    genres.to_s.split(",").map(&:strip).reject(&:blank?)
  end

  def theme_list
    themes.to_s.split(",").map(&:strip).reject(&:blank?)
  end
end
