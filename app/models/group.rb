class Group < ApplicationRecord
  belongs_to :school

  validates :name, presence: true, length: {minimum: 3, maximum: 255}
end
