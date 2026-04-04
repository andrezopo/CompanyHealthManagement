module Api
  module V1
    class EmployeesController < BaseController
      include Swagger::Blocks

      swagger_path "/api/v1/companies/{company_id}/employees" do
        operation :get do
          key :summary, "Listar funcionários de uma empresa"
          key :tags, ["Employees"]
          key :security, [{ bearer: [] }]
          parameter do
            key :name, :company_id
            key :in, :path
            key :required, true
            key :type, :integer
          end
          response 200 do
            key :description, "Lista de funcionários"
          end
        end

        operation :post do
          key :summary, "Cadastrar funcionário"
          key :tags, ["Employees"]
          key :security, [{ bearer: [] }]
          parameter do
            key :name, :company_id
            key :in, :path
            key :required, true
            key :type, :integer
          end
          parameter do
            key :name, :body
            key :in, :body
            key :required, true
            schema do
              property :name          do key :type, :string end
              property :cpf           do key :type, :string end
              property :date_of_birth do key :type, :string; key :format, :date end
              property :sex           do key :type, :string; key :enum, %w[male female] end
              property :department    do key :type, :string end
              property :job_title     do key :type, :string end
            end
          end
          response 201 do
            key :description, "Funcionário cadastrado"
          end
        end
      end

      before_action :set_company,  only: %i[index create]
      before_action :set_employee, only: %i[show update destroy]

      def index
        authorize Employee
        render json: @company.employees
      end

      def show
        authorize @employee
        render json: @employee
      end

      def create
        authorize Employee
        employee = @company.employees.new(employee_params)
        if employee.save
          render json: employee, status: :created
        else
          render json: { errors: employee.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def update
        authorize @employee
        if @employee.update(employee_params)
          render json: @employee
        else
          render json: { errors: @employee.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def destroy
        authorize @employee
        @employee.destroy
        head :no_content
      end

      private

      def set_company
        @company = Company.find(params[:company_id])
      end

      def set_employee
        @employee = Employee.find(params[:id])
      end

      def employee_params
        params.expect(employee: [ :name, :cpf, :date_of_birth, :sex, :department, :job_title ])
      end
    end
  end
end
