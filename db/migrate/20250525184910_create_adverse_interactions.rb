class CreateAdverseInteractions < ActiveRecord::Migration[8.0]
  def change
    create_table :adverse_interactions do |t|
      t.references :medication, null: false, foreign_key: { to_table: :medications }
      t.references :adverse_medication, null: false, foreign_key: { to_table: :medications }

      t.timestamps
    end
  end
end
