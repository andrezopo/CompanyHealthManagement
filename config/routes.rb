Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  namespace :api do
    namespace :v1 do
      # Autenticação
      post "auth/login",  to: "auth#login"
      post "auth/logout", to: "auth#logout"
      get  "auth/me",     to: "auth#me"

      # Empresas (acesso: doctor)
      resources :companies, only: %i[index show create update destroy] do
        # Técnicos vinculados a uma empresa
        resources :technicians, only: %i[index create destroy], shallow: true

        # Funcionários de uma empresa
        resources :employees, only: %i[index show create update destroy], shallow: true do
          # Avaliação de saúde completa de um funcionário (questionário + exames)
          resources :health_assessments, only: %i[index show create], shallow: true
        end
      end

      # Dashboard (acesso filtrado por role)
      namespace :dashboard do
        get :overview,   to: "reports#overview"
        get :risk_chart, to: "reports#risk_chart"
        get :stress,     to: "reports#stress"
      end
    end
  end
end
