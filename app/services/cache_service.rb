# frozen_string_literal: true

class CacheService
  include Singleton

  def initialize(redis: RedisClient)
    @redis = redis
  end

  def get(key)
    value = @redis.get("weather_forecast_#{key}")
    value.present? ? JSON.parse(value).symbolize_keys : nil
  end

  def set(key, value, ttl: 30.minutes)
    @redis.set("weather_forecast_#{key}", value.to_json, ex: ttl)
  end
end
