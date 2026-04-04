# Base de todas as policies — nega tudo por padrão.
# Em NestJS seria um Guard global que bloqueia qualquer rota não explicitamente liberada.
class ApplicationPolicy
  attr_reader :user, :record

  def initialize(user, record)
    @user   = user
    @record = record
  end

  def index?   = false
  def show?    = false
  def create?  = false
  def update?  = false
  def destroy? = false
end
