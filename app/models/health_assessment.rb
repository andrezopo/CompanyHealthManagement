class HealthAssessment < ApplicationRecord
  belongs_to :employee
  belongs_to :assessed_by, class_name: "User"

  has_many :questionnaire_responses, dependent: :destroy
  has_many :exam_results,            dependent: :destroy

  # Pontuação total calculada na hora — não persiste no banco.
  # Em NestJS seria um @VirtualColumn ou um getter na entity.
  def total_score
    questionnaire_responses.sum(:score) + exam_results.sum(:score)
  end

  def risk_classification
    case total_score
    when 0..9   then { level: 0, label: "Risco 0", action: "Manter estilo de vida" }
    when 10..27 then { level: 1, label: "Risco 1", action: "Melhorar estilo de vida" }
    when 28..45 then { level: 2, label: "Risco 2", action: "Mudar estilo de vida" }
    else             { level: 3, label: "Risco 3", action: "Mudar urgente estilo de vida" }
    end
  end
end
