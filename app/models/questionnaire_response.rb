class QuestionnaireResponse < ApplicationRecord
  # question_key: "smoking", "physical_fitness", "stress", "sleep", "weight_gain"
  # answer_key:   a opção escolhida pelo funcionário (ex: "none", "light", "moderate", "heavy")
  # score:        pontuação calculada pela resposta escolhida (definida em IqvScorer)

  VALID_QUESTION_KEYS = %w[smoking physical_fitness stress sleep weight_gain].freeze

  belongs_to :health_assessment

  validates :question_key, inclusion: { in: VALID_QUESTION_KEYS }
  validates :answer_key,   presence: true
  validates :score,        presence: true, numericality: { greater_than_or_equal_to: 0 }
end
