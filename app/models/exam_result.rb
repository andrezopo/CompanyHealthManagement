class ExamResult < ApplicationRecord
  # exam_key: "systolic_bp", "diastolic_bp", "bmi", "waist_circumference",
  #           "ldl_cholesterol", "triglycerides", "fasting_glucose", "uric_acid"
  # value:    resultado numérico do exame
  # unit:     unidade de medida (mmHg, kg/m², cm, mg/dL)
  # score:    pontuação calculada com base na faixa do IQV

  VALID_EXAM_KEYS = %w[
    systolic_bp diastolic_bp bmi waist_circumference
    ldl_cholesterol triglycerides fasting_glucose uric_acid
  ].freeze

  belongs_to :health_assessment

  validates :exam_key, inclusion: { in: VALID_EXAM_KEYS }
  validates :value,    presence: true, numericality: true
  validates :score,    presence: true, numericality: { greater_than_or_equal_to: 0 }
end
