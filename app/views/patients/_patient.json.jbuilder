json.extract! patient, :id, :date_of_birth, :gender, :phone, :address, :insurance_provider, :policy_number, :user_id, :created_at, :updated_at
json.url patient_url(patient, format: :json)
