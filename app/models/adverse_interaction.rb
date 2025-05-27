class AdverseInteraction < ApplicationRecord
  belongs_to :medication1, class_name: "Medication"
  belongs_to :medication2, class_name: "Medication"

  validates :medication1, :medication2, presence: true
  validates :description, presence: true
  validates :severity, presence: true, inclusion: { in: %w[mild moderate severe] }

  def medications
    [ medication1, medication2 ]
  end

  def adverse_medication_for(excluded_medication)
    medications.reject { |m| m == excluded_medication }.first
  end
end
