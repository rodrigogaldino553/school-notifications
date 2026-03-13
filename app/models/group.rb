class Group < ApplicationRecord
  belongs_to :school
  
  validates :name, presence: true, length: { maximum: 255 }
end
