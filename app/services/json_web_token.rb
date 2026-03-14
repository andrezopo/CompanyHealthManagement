# Em NestJS isso seria o JwtService do @nestjs/jwt.
# Em Rails, encapsulamos a gem jwt num PORO para não vazar detalhes de implementação.
class JsonWebToken
  DecodeError = Class.new(StandardError)

  EXPIRATION = 24.hours

  def self.encode(payload)
    JWT.encode(
      payload.merge(exp: EXPIRATION.from_now.to_i),
      secret,
      "HS256"
    )
  end

  def self.decode(token)
    decoded = JWT.decode(token, secret, true, algorithm: "HS256").first
    decoded.symbolize_keys
  rescue JWT::DecodeError => e
    raise DecodeError, e.message
  end

  def self.secret
    Rails.application.credentials.secret_key_base
  end
  private_class_method :secret
end
