class Cafe < ApplicationRecord
  has_many :animals, dependent: :destroy
  has_many :tweets, dependent: :nullify

  has_many_attached :exterior_images
  has_many_attached :uploaded_cat_images
  validates :name, presence: true
end