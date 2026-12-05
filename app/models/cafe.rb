class Cafe < ApplicationRecord
  has_many :animals, dependent: :destroy
  has_many :tweets, dependent: :nullify
end
