class Group < User
  belongs_to :school
  has_many :groups_students, class_name: 'GroupStudent', foreign_key: 'group_id'
  has_many :students, through: :groups_students

  validates :name, presence: true, length: {minimum: 3, maximum: 255}, uniqueness: {scope: :school_id}
end
