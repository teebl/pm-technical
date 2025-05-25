json.extract! practitioner, :id, :user_id, :specialty, :license_number, :created_at, :updated_at
json.url practitioner_url(practitioner, format: :json)
