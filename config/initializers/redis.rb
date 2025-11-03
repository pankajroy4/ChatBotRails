require "redis"

redis_url = Rails.application.credentials.dig(:redis, :url) || ENV.fetch("REDIS_URL", "redis://localhost:6379/0")

$redis = Redis.new(url: redis_url)
