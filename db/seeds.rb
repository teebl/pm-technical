# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end


patient_user = User.create!(
  email_address: "jd@example.com",
  password: "password123",
  first_name: "John",
  last_name: "Doe"
)

Patient.create!(
  date_of_birth: Date.new(1990, 8, 22),
  gender: 'Male',
  phone: '555-987-6543',
  address: '456 Oak Ave, Somewhere, CA',
  insurance_provider: 'Aetna',
  policy_number: 'AE87654321',
  user: patient_user
)
