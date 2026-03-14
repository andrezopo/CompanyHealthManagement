# Be sure to restart your server when you modify this file.

# Avoid CORS issues when API is called from the frontend app.
# Handle Cross-Origin Resource Sharing (CORS) in order to accept cross-origin Ajax requests.

# Read more: https://github.com/cyu/rack-cors

Rails.application.config.middleware.insert_before 0, Rack::Cors do
  allow do
    # Em desenvolvimento aceita qualquer origem; em produção restringir ao domínio do frontend.
    origins Rails.env.development? ? "*" : ENV.fetch("FRONTEND_URL")

    resource "*",
      headers: :any,
      methods: %i[get post put patch delete options head],
      expose:  ["Authorization"]
  end
end
