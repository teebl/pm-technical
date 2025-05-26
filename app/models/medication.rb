class Medication < ApplicationRecord
  has_many :patient_medications, dependent: :destroy
  has_many :patients, through: :patient_medications
end
