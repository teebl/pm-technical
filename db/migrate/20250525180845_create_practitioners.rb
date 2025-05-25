class CreatePractitioners < ActiveRecord::Migration[8.0]
  def change
    create_table :practitioners do |t|
      t.references :user, null: false, foreign_key: true
      t.string :specialty
      t.string :license_number

      t.timestamps
    end
  end
end
