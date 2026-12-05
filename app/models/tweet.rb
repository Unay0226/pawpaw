class Tweet < ApplicationRecord
  belongs_to :cafe, optional: true

  has_many :likes, dependent: :destroy
end