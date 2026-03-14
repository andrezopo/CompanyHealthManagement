class Employee < ApplicationRecord
  # Cintura Abdominal e Ácido Úrico têm faixas distintas por sexo no IQV
  enum :sex, { male: 0, female: 1 }

  belongs_to :company
  has_many   :health_assessments, dependent: :destroy

  validates :name,          presence: true
  validates :cpf,           presence: true, uniqueness: true
  validates :date_of_birth, presence: true
  validates :sex,           presence: true
end
