class MedicationsController < ApplicationController
  before_action :set_medication, only: [ :show ]

  def index
    @medications = policy_scope(Medication)
  end

  def show
    authorize @medication
  end

  private

  def set_medication
    @medication = Medication.find(params[:id])
  end
end
