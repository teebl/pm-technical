class Patient < ApplicationRecord
  belongs_to :user
  belongs_to :practitioner

  # Great talking point for tradeoffs here
  delegate :first_name, :last_name, :full_name, to: :user
end
