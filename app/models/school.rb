class School < ApplicationRecord
  has_many :groups, dependent: :destroy
  
  validates :name, presence: true, length: { maximum: 255 }
end
