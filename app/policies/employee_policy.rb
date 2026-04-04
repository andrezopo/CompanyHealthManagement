class EmployeePolicy < ApplicationPolicy
  # Doctor vê tudo; company_admin e technician veem só da própria empresa
  def index?  = doctor? || same_company?
  def show?   = doctor? || same_company?
  def create? = doctor? || company_admin? || technician?
  def update? = doctor? || company_admin?
  def destroy? = doctor?

  private

  def doctor?        = user.doctor?
  def company_admin? = user.company_admin?
  def technician?    = user.technician?

  def same_company?
    user.company_id == record.company_id
  end
end
