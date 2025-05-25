class CreateMedications < ActiveRecord::Migration[8.0]
  def change
    create_table :medications do |t|
      t.string :name
      t.string :dosage
      t.string :frequency

      t.timestamps
    end
  end
end
