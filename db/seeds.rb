# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

# Create practitioner user
practitioner_user = User.create(
  email_address: "jsh@example.com",
  password: "password123",
  first_name: "Jane",
  last_name: "Smith"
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

medications[0].adverse_interactions.create(adverse_medication: medications[1]) # Ibuprofen <> Amoxicillin
medications[2].adverse_interactions.create(adverse_medication: medications[3]) # Warfarin <> Aspirin
medications[0].adverse_interactions.create(adverse_medication: medications[2]) # Ibuprofen <> Warfarin

# Create patient user
patient_user = User.create(
  email_address: "jd@example.com",
  password: "password123",
  first_name: "John",
  last_name: "Doe"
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
