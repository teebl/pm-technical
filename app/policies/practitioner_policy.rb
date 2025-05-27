class PractitionerPolicy
  attr_reader :user, :practitioner

  def initialize(user, practitioner)
    @user = user
    @practitioner = practitioner
  end

  def index?
    user.practitioner?
  end

  def show?
    user.practitioner?
  end

  def create?
    user.practitioner?
  end

  def new?
    create?
  end

  def update?
    user.practitioner?
  end

  def edit?
    update?
  end

  def destroy?
    user.practitioner?
  end

  class Scope
    attr_reader :user, :scope

    def initialize(user, scope)
      @user = user
      @scope = scope
    end

    def resolve
      if user.practitioner?
        scope.all
      else
        scope.none
      end
    end
  end
end
