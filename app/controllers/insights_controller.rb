class InsightsController < ApplicationController
  def index
    authorize :practitioner

    # Get all patient ages
    ages = policy_scope(Patient).pluck(:date_of_birth).map { |dob| age_from_dob(dob) }

    @age_stats = {
      average: (ages.sum.to_f / ages.size).round(1),
      distribution: age_distribution(ages),
      count: ages.size
    }

    # Medication statistics
    @medication_stats = {
      top_medications: top_medications,
      patients_with_risks: patients_with_potential_risks
    }
  end

  private

  def top_medications
    PatientMedication.joins(:medication)
      .group(:medication_id)
      .order("count_all DESC")
      .limit(5)
      .count
      .transform_keys { |id| Medication.find(id).name }
  end

  def patients_with_potential_risks
    patients = policy_scope(Patient).includes(patient_medications: :medication)
    at_risk_patients = patients.select do |patient|
      medications = patient.medications
      medications.any? do |med1|
        medications.any? do |med2|
          next if med1 == med2
          AdverseInteraction.exists?(medication1: med1, medication2: med2) ||
            AdverseInteraction.exists?(medication1: med2, medication2: med1)
        end
      end
    end
    at_risk_patients.size
  end

  def age_from_dob(dob)
    now = Time.now.utc.to_date
    now.year - dob.year - ((now.month > dob.month || (now.month == dob.month && now.day >= dob.day)) ? 0 : 1)
  end

  def age_distribution(ages)
    groups = (0..100).step(10).each_cons(2).map { |a, b| "#{a}-#{b-1}" }
    groups << "100+"

    ages.each_with_object(Hash.new(0)) do |age, counts|
      group = case age
      when 0..9 then "0-9"
      when 10..19 then "10-19"
      when 20..29 then "20-29"
      when 30..39 then "30-39"
      when 40..49 then "40-49"
      when 50..59 then "50-59"
      when 60..69 then "60-69"
      when 70..79 then "70-79"
      when 80..89 then "80-89"
      when 90..99 then "90-99"
      else "100+"
      end
      counts[group] += 1
    end
  end
end
