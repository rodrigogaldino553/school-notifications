class GroupStudent < ApplicationRecord
  belongs_to :groups
  belongs_to :students
end
