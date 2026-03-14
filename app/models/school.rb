class School < ApplicationRecord
  has_many :groups, dependent: :destroy

  validates :name, presence: true, length: {minimum: 3, maximum: 255}
end
