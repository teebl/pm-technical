class MedicationPolicy
  attr_reader :user, :medication

  def initialize(user, medication)
    @user = user
    @medication = medication
  end

  def index?
    user.present?
  end

  def show?
    user.present?
  end

  def create?
    user.practitioner? || user.admin?
  end

  def new?
    create?
  end

  def update?
    user.practitioner? || user.admin?
  end

  def edit?
    update?
  end

  def destroy?
    user.practitioner? || user.admin?
  end

  class Scope
    attr_reader :user, :scope

    def initialize(user, scope)
      @user = user
      @scope = scope
    end

    def resolve
      if user.present?
        scope.all
      else
        scope.none
      end
    end
  end
end
