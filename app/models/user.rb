class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy
  has_many :patients, dependent: :destroy

  enum :role, { patient: 0, practitioner: 1, admin: 2 }, default: :patient, validate: true

  normalizes :email_address, with: ->(e) { e.strip.downcase }

  validates :first_name, presence: true
  validates :last_name, presence: true

  def full_name
    "#{first_name} #{last_name}"
  end
end
