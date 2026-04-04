module Api
  module V1
    class AuthController < BaseController
      include Swagger::Blocks

      skip_before_action :authenticate!, only: :login

      swagger_path "/api/v1/auth/login" do
        operation :post do
          key :summary, "Login"
          key :description, "Autentica o usuário e retorna um token JWT"
          key :tags, ["Auth"]
          parameter do
            key :name, :body
            key :in, :body
            key :required, true
            schema do
              property :email do
                key :type, :string
                key :example, "usuario@empresa.com"
              end
              property :password do
                key :type, :string
                key :example, "senha123"
              end
            end
          end
          response 200 do
            key :description, "Token JWT gerado com sucesso"
          end
          response 401 do
            key :description, "Credenciais inválidas"
          end
        end
      end

      swagger_path "/api/v1/auth/me" do
        operation :get do
          key :summary, "Usuário atual"
          key :description, "Retorna os dados do usuário autenticado"
          key :tags, ["Auth"]
          key :security, [{ bearer: [] }]
          response 200 do
            key :description, "Dados do usuário"
          end
        end
      end

      def login
        user = User.find_by(email: params[:email])

        if user&.authenticate(params[:password])
          token = JsonWebToken.encode(user_id: user.id)
          render json: { token:, user: user_payload(user) }
        else
          render json: { error: "Credenciais inválidas" }, status: :unauthorized
        end
      end

      def logout
        # JWT é stateless — o client descarta o token.
        # Numa implementação com refresh tokens, invalidaríamos aqui.
        render json: { message: "Logout realizado com sucesso" }
      end

      def me
        render json: user_payload(current_user)
      end

      private

      def user_payload(user)
        {
          id:      user.id,
          name:    user.name,
          email:   user.email,
          role:    user.role,
          company: user.company_id
        }
      end
    end
  end
end
