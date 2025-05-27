class InsightsController < ApplicationController
  def index
    @patients = policy_scope(Patient)
  end
end
