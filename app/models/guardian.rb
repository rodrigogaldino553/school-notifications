class Guardian < User
  has_many :guardians_students, class_name: 'GuardianStudent', foreign_key: 'guardian_id'
  has_many :students, through: :guardians_students
end
