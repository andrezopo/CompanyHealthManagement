class User < ApplicationRecord
  has_secure_password

  # Em NestJS/Express isso seria um enum no TypeScript + @Column com enum no TypeORM.
  # Em Rails, enum mapeia integers no banco para símbolos no código — simples e sem gem extra.
  enum :role, {
    employee:  0,
    technician: 1,
    company_admin: 2,
    doctor: 3
  }

  belongs_to :company, optional: true

  validates :name,  presence: true
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validate  :doctor_has_no_company
  validate  :non_doctor_requires_company

  private

  def doctor_has_no_company
    errors.add(:company, "não deve ser informada para o perfil de médico") if doctor? && company_id.present?
  end

  def non_doctor_requires_company
    errors.add(:company, "é obrigatória para este perfil") if !doctor? && company_id.blank?
  end
end
