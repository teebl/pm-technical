class PractitionerPolicy
  attr_reader :user, :practitioner

  def initialize(user, practitioner)
    @user = user
    @practitioner = practitioner
  end

  def index?
    user.admin? || user.practitioner?
  end

  def show?
    user.admin? || user.practitioner?
  end

  def create?
    user.admin? || user.practitioner?
  end

  def new?
    create?
  end

  def update?
    user.admin? || user.practitioner?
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
      if user.admin? || user.practitioner?
        scope.all
      else
        scope.none
      end
    end
  end
end
