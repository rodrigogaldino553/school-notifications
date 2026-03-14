class CreateGroupStudents < ActiveRecord::Migration[8.1]
  def change
    create_table :group_students do |t|
      t.references :groups, null: false, foreign_key: true
      t.references :students, null: false, foreign_key: true

      t.timestamps
    end
  end
end
