class CreateGuardianStudents < ActiveRecord::Migration[8.1]
  def change
    create_table :guardian_students do |t|
      t.references :guardian, null: false, foreign_key: true
      t.references :student, null: false, foreign_key: true

      t.timestamps
    end
  end
end
