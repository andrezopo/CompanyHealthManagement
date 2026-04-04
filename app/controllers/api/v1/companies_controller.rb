module Api
  module V1
    class CompaniesController < BaseController
      include Swagger::Blocks

      swagger_path "/api/v1/companies" do
        operation :get do
          key :summary, "Listar empresas"
          key :description, "Retorna todas as empresas (apenas doctor)"
          key :tags, ["Companies"]
          key :security, [{ bearer: [] }]
          response 200 do
            key :description, "Lista de empresas"
          end
        end

        operation :post do
          key :summary, "Criar empresa"
          key :tags, ["Companies"]
          key :security, [{ bearer: [] }]
          parameter do
            key :name, :body
            key :in, :body
            key :required, true
            schema do
              property :name do
                key :type, :string
                key :example, "Empresa XYZ"
              end
              property :cnpj do
                key :type, :string
                key :example, "12.345.678/0001-99"
              end
            end
          end
          response 201 do
            key :description, "Empresa criada"
          end
        end
      end

      swagger_path "/api/v1/companies/{id}" do
        operation :get do
          key :summary, "Buscar empresa"
          key :tags, ["Companies"]
          key :security, [{ bearer: [] }]
          parameter do
            key :name, :id
            key :in, :path
            key :required, true
            key :type, :integer
          end
          response 200 do
            key :description, "Dados da empresa"
          end
        end
      end

      before_action :set_company, only: %i[show update destroy]

      def index
        authorize Company
        render json: Company.all
      end

      def show
        authorize @company
        render json: @company
      end

      def create
        authorize Company
        company = Company.new(company_params)
        if company.save
          render json: company, status: :created
        else
          render json: { errors: company.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def update
        authorize @company
        if @company.update(company_params)
          render json: @company
        else
          render json: { errors: @company.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def destroy
        authorize @company
        @company.destroy
        head :no_content
      end

      private

      def set_company
        @company = Company.find(params[:id])
      end

      def company_params
        params.expect(company: [ :name, :cnpj ])
      end
    end
  end
end
