class HealthAssessmentPolicy < ApplicationPolicy
  # Doctor vê tudo; demais roles veem só da própria empresa
  def index?  = doctor? || same_company?
  def show?   = doctor? || same_company?

  # Apenas technician e doctor criam avaliações
  def create? = doctor? || technician?

  private

  def doctor?     = user.doctor?
  def technician? = user.technician?

  def same_company?
    user.company_id == record.employee.company_id
  end
end
