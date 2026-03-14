class Group < ApplicationRecord
  belongs_to :school
  has_many :enrollments, class_name: 'Enrollment', foreign_key: 'group_id'
  has_many :students, through: :enrollments

  validates :name, presence: true, length: {minimum: 3, maximum: 255}, uniqueness: {scope: :school_id}
end
