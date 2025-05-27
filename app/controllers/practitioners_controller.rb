class PractitionersController < ApplicationController
  before_action :set_practitioner, only: %i[ show edit update destroy ]

  # GET /practitioners or /practitioners.json
  def index
    @practitioners = policy_scope(Practitioner)
  end

  # GET /practitioners/1 or /practitioners/1.json
  def show
    authorize @practitioner
  end

  # GET /practitioners/new
  def new
    @practitioner = Practitioner.new
    authorize @practitioner
  end

  # GET /practitioners/1/edit
  def edit
    authorize @practitioner
  end

  # POST /practitioners or /practitioners.json
  def create
    @practitioner = Practitioner.new(practitioner_params)
    authorize @practitioner

    respond_to do |format|
      if @practitioner.save
        format.html { redirect_to @practitioner, notice: "Practitioner was successfully created." }
        format.json { render :show, status: :created, location: @practitioner }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @practitioner.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /practitioners/1 or /practitioners/1.json
  def update
    authorize @practitioner
    respond_to do |format|
      if @practitioner.update(practitioner_params)
        format.html { redirect_to @practitioner, notice: "Practitioner was successfully updated." }
        format.json { render :show, status: :ok, location: @practitioner }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @practitioner.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /practitioners/1 or /practitioners/1.json
  def destroy
    authorize @practitioner
    @practitioner.destroy!

    respond_to do |format|
      format.html { redirect_to practitioners_path, status: :see_other, notice: "Practitioner was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_practitioner
      @practitioner = Practitioner.find(params.require(:id))
    end

    # Only allow a list of trusted parameters through.
    def practitioner_params
      params.require(:practitioner).permit(:user_id, :specialty, :license_number)
    end
end
