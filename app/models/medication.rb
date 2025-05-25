class Medication < ApplicationRecord
  has_many :patient_medications, dependent: :destroy
  has_many :patients, through: :patient_medications

  has_many :adverse_interactions, foreign_key: :medication_id, dependent: :destroy, class_name: "AdverseInteraction"

  after_save :create_reverse_interaction, if: :saved_change_to_adverse_interactions?

  private

  # I'm thinking here, would this be better suited to live in the AdverseInteraction model?
  # Would be worth investigation outside a demonstration
  def create_reverse_interaction
    adverse_interactions.each do |interaction|
      unless AdverseInteraction.exists?(medication_id: interaction.adverse_medication_id,
                                     adverse_medication_id: interaction.medication_id)
        AdverseInteraction.create!(
          medication_id: interaction.adverse_medication_id,
          adverse_medication_id: interaction.medication_id
        )
      end
    end
  end
end
