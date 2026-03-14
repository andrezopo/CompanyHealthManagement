# Em NestJS, guards e interceptors globais ficam registrados no AppModule.
# Em Rails, a lógica compartilhada fica no controller base — todos os outros herdam dele.
module Api
  module V1
    class BaseController < ApplicationController
      include Pundit::Authorization

      before_action :authenticate!

      rescue_from Pundit::NotAuthorizedError, with: :forbidden
      rescue_from ActiveRecord::RecordNotFound,  with: :not_found

      private

      def authenticate!
        token = request.headers["Authorization"]&.split(" ")&.last
        payload = JsonWebToken.decode(token)
        @current_user = User.find(payload[:user_id])
      rescue JsonWebToken::DecodeError, ActiveRecord::RecordNotFound
        render json: { error: "Não autorizado" }, status: :unauthorized
      end

      def current_user
        @current_user
      end

      def forbidden
        render json: { error: "Acesso negado" }, status: :forbidden
      end

      def not_found
        render json: { error: "Recurso não encontrado" }, status: :not_found
      end
    end
  end
end
