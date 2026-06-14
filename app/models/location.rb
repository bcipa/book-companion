class Location < ApplicationRecord
  belongs_to :book

  has_many :chapter_locations, dependent: :destroy
  has_many :chapters, through: :chapter_locations
  has_many :events, dependent: :nullify
  has_many :notes, as: :notable, dependent: :destroy

  validates :name, presence: true
end
