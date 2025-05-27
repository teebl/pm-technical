class CreateAdverseInteractions < ActiveRecord::Migration[8.0]
  def change
    drop_table :adverse_interactions if table_exists?(:adverse_interactions)

    create_table :adverse_interactions do |t|
      t.references :medication1, foreign_key: { to_table: :medications }
      t.references :medication2, foreign_key: { to_table: :medications }
      t.text :description, null: false
      t.string :severity, null: false

      t.timestamps
    end

    add_index :adverse_interactions, [ :medication1_id, :medication2_id ], unique: true
  end
end
