module Api
  module V1
    class AuthController < BaseController
      skip_before_action :authenticate!, only: :login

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
