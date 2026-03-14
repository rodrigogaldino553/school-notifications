class CreateGuardians < ActiveRecord::Migration[8.1]
  def change
    create_table :guardians do |t|
      t.timestamps
    end
  end
end
