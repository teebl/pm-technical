class Patient < ApplicationRecord
  belongs_to :user
  belongs_to :practitioner
  has_many :patient_medications, dependent: :destroy
  has_many :medications, through: :patient_medications

  # Great talking point for tradeoffs here
  delegate :first_name, :last_name, :full_name, to: :user
end
