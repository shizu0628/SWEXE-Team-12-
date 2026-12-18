class PhotoPost < ApplicationRecord
  belongs_to :user
  belongs_to :spot
  has_one_attached :image

  validates :title, presence: true
  validates :comment, presence: true
end