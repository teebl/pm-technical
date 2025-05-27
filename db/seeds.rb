require 'ffaker'

# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

# Create admin user
admin_user = User.create(
  email_address: "admin@example.com",
  password: "purposemed",
  first_name: "Admin",
  last_name: "User",
  role: :admin
)

# Create practitioner user
practitioner_user = User.create(
  email_address: "prac@example.com",
  password: "purposemed",
  first_name: "Jane",
  last_name: "Smith",
  role: :practitioner
)

# Create practitioner
practitioner = Practitioner.create(
  user: practitioner_user,
  specialty: "Cardiology",
  license_number: "MD123456",
)

# Create sample medications
medications = Medication.create([
  { name: 'Ibuprofen', dosage: '200mg', frequency: 'Every 6 hours as needed' },
  { name: 'Amoxicillin', dosage: '500mg', frequency: 'Three times daily' },
  { name: 'Warfarin', dosage: '5mg', frequency: 'Once daily' },
  { name: 'Aspirin', dosage: '81mg', frequency: 'Once daily' }
])

# Create patient user
patient_user = User.create(
  email_address: "patient@example.com",
  password: "purposemed",
  first_name: "John",
  last_name: "Doe",
  role: :patient
)

# Create patient associated with practitioner
Patient.create(
  user: patient_user,
  practitioner: practitioner,
  date_of_birth: Date.new(1990, 8, 22),
  gender: 'Male',
  phone: '555-987-6543',
  address: '456 Oak Ave, Somewhere, CA',
  insurance_provider: 'Aetna',
  policy_number: 'AE87654321',
  medications: [ medications[0] ]
)

# Create sample adverse interactions
AdverseInteraction.create([
  {
    medication1: medications[2], # Warfarin
    medication2: medications[3], # Aspirin
    description: "Increased risk of bleeding",
    severity: "moderate"
  },
  {
    medication1: medications[0], # Ibuprofen
    medication2: medications[2], # Warfarin
    description: "Increased risk of bleeding and reduced Warfarin effectiveness",
    severity: "severe"
  }
])

# Create mock patients in a transaction

ActiveRecord::Base.transaction do
  50.times do
  first_name = FFaker::Name.first_name
  last_name = FFaker::Name.last_name

  user = User.create(
    email_address: FFaker::Internet.email("#{first_name}.#{last_name}"),
    password: "password123",
    first_name: first_name,
    last_name: last_name,
    role: :patient
  )

  Patient.create(
    user: user,
    practitioner: practitioner,
    date_of_birth: FFaker::Time.between(100.years.ago, 18.years.ago),
    gender: FFaker::Gender.random,
    phone: FFaker::PhoneNumber.short_phone_number,
    address: FFaker::Address.street_address,
    insurance_provider: [ "Aetna", "Blue Cross", "United Healthcare", "Cigna", "Medicare" ].sample,
    policy_number: FFaker::Identification.ssn,
    medications: medications.sample(rand(1..3))
  )
  end
end
