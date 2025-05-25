class Practitioner < ApplicationRecord
  belongs_to :user
  has_many :patients

  delegate :first_name, :last_name, :full_name, to: :user
end
