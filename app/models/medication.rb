class Medication < ApplicationRecord
  has_many :patient_medications, dependent: :destroy
  has_many :patients, through: :patient_medications

  has_many :interactions_as_medication1, class_name: "AdverseInteraction", foreign_key: "medication1_id", dependent: :destroy
  has_many :interactions_as_medication2, class_name: "AdverseInteraction", foreign_key: "medication2_id", dependent: :destroy

  def adverse_interactions
    AdverseInteraction.where("medication1_id = ? OR medication2_id = ?", id, id)
  end
end
