class AdverseInteraction < ApplicationRecord
  belongs_to :medication, class_name: "Medication"
  belongs_to :adverse_medication, class_name: "Medication"

  validates :medication_id, uniqueness: { scope: :adverse_medication_id }
end
