class Student < User
  has_many :groups_students, class_name: 'GroupStudent', foreign_key: 'student_id'
  has_many :groups, through: :groups_students
  has_many :guardians_students, class_name: 'GuardianStudent', foreign_key: 'guardian_id'
  has_many :guardians, through: :guardians_students
end
