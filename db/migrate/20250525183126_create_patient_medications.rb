class CreatePatientMedications < ActiveRecord::Migration[8.0]
  def change
    create_table :patient_medications do |t|
      t.references :patient, null: false, foreign_key: true
      t.references :medication, null: false, foreign_key: true

      t.timestamps
    end
  end
end
