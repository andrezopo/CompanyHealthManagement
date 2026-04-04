module Api
  module V1
    class HealthAssessmentsController < BaseController
      include Swagger::Blocks

      swagger_path "/api/v1/employees/{employee_id}/health_assessments" do
        operation :get do
          key :summary, "Listar avaliações de um funcionário"
          key :tags, ["Health Assessments"]
          key :security, [{ bearer: [] }]
          parameter do
            key :name, :employee_id
            key :in, :path
            key :required, true
            key :type, :integer
          end
          response 200 do
            key :description, "Lista de avaliações com pontuação e classificação de risco"
          end
        end

        operation :post do
          key :summary, "Criar avaliação de saúde completa"
          key :description, "Recebe respostas do questionário + resultados de exames e calcula a pontuação IQV"
          key :tags, ["Health Assessments"]
          key :security, [{ bearer: [] }]
          parameter do
            key :name, :employee_id
            key :in, :path
            key :required, true
            key :type, :integer
          end
          response 201 do
            key :description, "Avaliação criada com classificação de risco calculada"
          end
        end
      end

      swagger_path "/api/v1/health_assessments/{id}" do
        operation :get do
          key :summary, "Detalhe de uma avaliação"
          key :tags, ["Health Assessments"]
          key :security, [{ bearer: [] }]
          parameter do
            key :name, :id
            key :in, :path
            key :required, true
            key :type, :integer
          end
          response 200 do
            key :description, "Avaliação com pontuação total e classificação de risco"
          end
        end
      end

      before_action :set_employee, only: %i[index create]
      before_action :set_assessment, only: :show

      def index
        authorize HealthAssessment
        render json: @employee.health_assessments
      end

      def show
        authorize @assessment
        render json: assessment_json(@assessment)
      end

      def create
        authorize HealthAssessment
        assessment = @employee.health_assessments.new(assessed_by: current_user)

        ActiveRecord::Base.transaction do
          assessment.save!
          build_questionnaire_responses(assessment)
          build_exam_results(assessment)
        end

        render json: assessment_json(assessment), status: :created
      rescue ActiveRecord::RecordInvalid => e
        render json: { errors: e.message }, status: :unprocessable_entity
      end

      private

      def set_employee
        @employee = Employee.find(params[:employee_id])
      end

      def set_assessment
        @assessment = HealthAssessment.find(params[:id])
      end

      def build_questionnaire_responses(assessment)
        Array(params[:questionnaire_responses]).each do |response|
          score = IqvScorer.score_question(response[:question_key], response[:answer_key])
          assessment.questionnaire_responses.create!(
            question_key: response[:question_key],
            answer_key:   response[:answer_key],
            score:        score
          )
        end
      end

      def build_exam_results(assessment)
        sex = assessment.employee.sex.to_sym
        Array(params[:exam_results]).each do |result|
          score = IqvScorer.score_exam(result[:exam_key], result[:value].to_f, sex)
          assessment.exam_results.create!(
            exam_key: result[:exam_key],
            value:    result[:value],
            unit:     result[:unit],
            score:    score
          )
        end
      end

      def assessment_json(assessment)
        {
          id:           assessment.id,
          employee_id:  assessment.employee_id,
          assessed_by:  assessment.assessed_by_id,
          completed_at: assessment.completed_at,
          total_score:  assessment.total_score,
          risk:         assessment.risk_classification
        }
      end
    end
  end
end
