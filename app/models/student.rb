class Student < User
  has_many :enrollments, class_name: 'Enrollment', foreign_key: 'user_id'
  has_many :groups, through: :enrollments, class_name: "Group"
  # has_many :guardians_students, class_name: 'GuardianStudent', foreign_key: 'guardian_id'
  # has_many :guardians, through: :guardians_students
end
