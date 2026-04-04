class CompanyPolicy < ApplicationPolicy
  # Apenas doctor gerencia empresas
  def index?   = doctor?
  def show?    = doctor? || same_company?
  def create?  = doctor?
  def update?  = doctor?
  def destroy? = doctor?

  private

  def doctor?
    user.doctor?
  end

  def same_company?
    user.company_id == record.id
  end
end
