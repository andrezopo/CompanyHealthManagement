# IqvScorer — encapsula toda a lógica de pontuação do Índice de Qualidade de Vida.
#
# Em NestJS/Express isso seria um Service injetável (@Injectable).
# Em Rails, um Plain Old Ruby Object (PORO) em app/services/ é o padrão — sem herança,
# sem framework, só Ruby. Fácil de testar isoladamente.
#
# Uso:
#   IqvScorer.score_question("smoking", "none")         # => 0
#   IqvScorer.score_exam("systolic_bp", 145, :female)   # => 2
class IqvScorer
  # ---------------------------------------------------------------------------
  # Questionário de Saúde (respondido pelo funcionário)
  # ---------------------------------------------------------------------------
  QUESTIONNAIRE_SCORES = {
    "smoking" => {
      "none"   => 0,
      "light"  => 3,  # 1-10 cigarros/dia
      "medium" => 6,  # 11-20 cigarros/dia
      "heavy"  => 9   # >20 cigarros/dia
    },
    "physical_fitness" => {
      "active"          => 0,  # 5+ vezes/semana
      "moderately"      => 3,  # 3-4 vezes/semana
      "lightly"         => 6,  # 1-2 vezes/semana
      "sedentary"       => 9
    },
    "stress" => {
      "none"            => 0,  # 0-3
      "mild"            => 2,  # 4-5, sem sintomas
      "moderate"        => 4,  # 6-8 e/ou com sintomas
      "severe"          => 6   # 9-10 e/ou com dça psicossomática
    },
    "sleep" => {
      "normal"          => 0,
      "irregular"       => 2,  # mudança de turno
      "sporadic_insomnia" => 4, # até 1x/mês
      "frequent_insomnia" => 6  # semanalmente
    },
    "weight_gain" => {
      "none"    => 0,  # < 1 kg
      "low"     => 2,  # 1-2 kg/ano
      "medium"  => 4,  # 2,1-4 kg/ano
      "high"    => 6   # > 4 kg/ano
    }
  }.freeze

  # ---------------------------------------------------------------------------
  # Exame Clínico e Laboratorial (preenchido pelo técnico)
  # Cada entrada: array de [limite_superior, pontuação] em ordem crescente.
  # O último item usa Float::INFINITY como limite.
  # ---------------------------------------------------------------------------
  EXAM_RANGES = {
    "systolic_bp" => [
      [139, 0], [159, 2], [179, 4], [Float::INFINITY, 6]
    ],
    "diastolic_bp" => [
      [89, 0], [99, 3], [109, 6], [Float::INFINITY, 10]
    ],
    "bmi" => [
      [24.99, 0], [29.99, 3], [34.99, 6], [Float::INFINITY, 10]
    ],
    # Cintura Abdominal — apenas sexo feminino
    "waist_circumference" => {
      female: [[87, 0], [91, 2], [95, 4], [Float::INFINITY, 6]]
    },
    "ldl_cholesterol" => [
      [130, 0], [159, 3], [189, 6], [Float::INFINITY, 10]
    ],
    "triglycerides" => [
      [149, 0], [200, 3], [499, 6], [Float::INFINITY, 10]
    ],
    "fasting_glucose" => [
      [99, 0], [125, 3], [150, 6], [Float::INFINITY, 10]
    ],
    # Ácido Úrico — apenas sexo feminino
    "uric_acid" => {
      female: [[6.9, 0], [7.7, 2], [8.5, 4], [Float::INFINITY, 6]]
    }
  }.freeze

  def self.score_question(question_key, answer_key)
    QUESTIONNAIRE_SCORES.dig(question_key, answer_key) ||
      raise(ArgumentError, "Resposta '#{answer_key}' inválida para '#{question_key}'")
  end

  def self.score_exam(exam_key, value, sex = nil)
    ranges = EXAM_RANGES[exam_key]
    raise ArgumentError, "Exame desconhecido: #{exam_key}" if ranges.nil?

    # Marcadores com faixas por sexo (Hash com chave :female)
    if ranges.is_a?(Hash)
      return 0 unless sex.to_sym == :female

      ranges = ranges[:female]
    end

    ranges.each do |(ceiling, score)|
      return score if value <= ceiling
    end
  end
end
