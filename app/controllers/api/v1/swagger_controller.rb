module Api
  module V1
    class SwaggerController < ActionController::API
      include Swagger::Blocks

      swagger_root do
        key :swagger, "2.0"
        info do
          key :title, "Health Management API"
          key :version, "1.0.0"
          key :description, "Plataforma de gestão de saúde ocupacional baseada no IQV"
        end
        key :host, "localhost:3000"
        key :basePath, "/"
        key :consumes, ["application/json"]
        key :produces, ["application/json"]
        security_definition :bearer do
          key :type, :apiKey
          key :name, "Authorization"
          key :in, :header
          key :description, "Token JWT no formato: Bearer <token>"
        end
      end

      # Coleta os blocos de todos os controllers que incluem Swagger::Blocks
      SWAGGERED_CLASSES = [
        Api::V1::AuthController,
        Api::V1::CompaniesController,
        Api::V1::EmployeesController,
        Api::V1::HealthAssessmentsController,
        self
      ].freeze

      def index
        render json: Swagger::Blocks.build_root_json(SWAGGERED_CLASSES)
      end
    end
  end
end
