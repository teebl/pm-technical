class PatientPolicy
  attr_reader :user, :patient

  def initialize(user, patient)
    @user = user
    @patient = patient
  end

  def index?
    user.practitioner? || user.admin?
  end

  def show?
    user.practitioner? || user == patient.user || user.admin?
  end

  def create?
    user.admin? || user.practitioner?
  end

  def new?
    create?
  end

  def update?
    user.admin? || user.practitioner? || user == patient.user
  end

  def edit?
    update?
  end

  def destroy?
    user.admin? || user.practitioner?
  end

  class Scope
    attr_reader :user, :scope

    def initialize(user, scope)
      @user = user
      @scope = scope
    end

    def resolve
      if user.practitioner? || user.admin?
        scope.all
      else
        scope.where(user_id: user.id)
      end
    end
  end
end
